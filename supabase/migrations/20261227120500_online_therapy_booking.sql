BEGIN;

CREATE EXTENSION IF NOT EXISTS btree_gist WITH SCHEMA extensions;

CREATE SCHEMA therapy_private AUTHORIZATION CURRENT_USER;
REVOKE ALL ON SCHEMA therapy_private FROM PUBLIC, anon, authenticated;

CREATE TABLE therapy_private.members (
  user_id uuid PRIMARY KEY REFERENCES auth.users (id),
  role text NOT NULL CHECK (role IN ('client', 'therapist', 'admin')),
  verified boolean NOT NULL DEFAULT false
);

CREATE TABLE therapy_private.slots (
  id uuid PRIMARY KEY,
  therapist_id uuid NOT NULL REFERENCES therapy_private.members (user_id),
  starts_at timestamptz NOT NULL,
  ends_at timestamptz NOT NULL,
  CHECK (pg_catalog.isfinite(starts_at) AND pg_catalog.isfinite(ends_at)),
  CHECK (starts_at < ends_at),
  EXCLUDE USING gist (
    therapist_id extensions.gist_uuid_ops WITH =,
    pg_catalog.tstzrange(starts_at, ends_at, '[)') pg_catalog.range_ops WITH &&
  )
);

CREATE TABLE therapy_private.appointments (
  id uuid PRIMARY KEY DEFAULT pg_catalog.gen_random_uuid(),
  slot_id uuid NOT NULL REFERENCES therapy_private.slots (id),
  client_id uuid NOT NULL REFERENCES therapy_private.members (user_id),
  request_id uuid NOT NULL,
  created_at timestamptz NOT NULL DEFAULT pg_catalog.now(),
  cancelled_at timestamptz,
  cancel_reason text,
  CONSTRAINT appointments_client_request_key UNIQUE (client_id, request_id),
  CHECK (
    (cancelled_at IS NULL AND cancel_reason IS NULL)
    OR (
      cancelled_at IS NOT NULL
      AND cancel_reason IS NOT NULL
      AND cancel_reason = pg_catalog.btrim(cancel_reason)
      AND pg_catalog.char_length(cancel_reason) BETWEEN 1 AND 256
    )
  )
);

CREATE UNIQUE INDEX appointments_one_active_per_slot
  ON therapy_private.appointments (slot_id)
  WHERE cancelled_at IS NULL;

CREATE INDEX slots_therapist_starts_at
  ON therapy_private.slots (therapist_id, starts_at);

REVOKE ALL ON TABLE therapy_private.members FROM PUBLIC, anon, authenticated;
REVOKE ALL ON TABLE therapy_private.slots FROM PUBLIC, anon, authenticated;
REVOKE ALL ON TABLE therapy_private.appointments FROM PUBLIC, anon, authenticated;

ALTER TABLE therapy_private.members ENABLE ROW LEVEL SECURITY;
ALTER TABLE therapy_private.slots ENABLE ROW LEVEL SECURITY;
ALTER TABLE therapy_private.appointments ENABLE ROW LEVEL SECURITY;

CREATE FUNCTION public.therapy_book(p_slot_id uuid, p_request_id uuid)
RETURNS uuid
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  v_uid uuid := auth.uid();
  v_role text;
  v_existing_id uuid;
  v_existing_slot uuid;
  v_therapist_id uuid;
  v_starts_at timestamptz;
  v_verified boolean;
  v_therapist_role text;
  v_id uuid;
BEGIN
  IF v_uid IS NULL THEN
    RAISE EXCEPTION 'not_authenticated' USING ERRCODE = '28000';
  END IF;
  IF p_slot_id IS NULL OR p_request_id IS NULL THEN
    RAISE EXCEPTION 'invalid_input' USING ERRCODE = '22023';
  END IF;

  -- Lock the client first so one client's request receipts are serialized.
  SELECT m.role INTO v_role
  FROM therapy_private.members m
  WHERE m.user_id = v_uid
  FOR UPDATE;

  IF v_role IS DISTINCT FROM 'client' THEN
    RAISE EXCEPTION 'not_authorized' USING ERRCODE = '42501';
  END IF;

  -- Receipt lookup is authoritative under the client lock; no insert conflict handler.
  SELECT a.id, a.slot_id INTO v_existing_id, v_existing_slot
  FROM therapy_private.appointments a
  WHERE a.client_id = v_uid AND a.request_id = p_request_id;

  IF FOUND THEN
    IF v_existing_slot = p_slot_id THEN
      RETURN v_existing_id;
    END IF;
    RAISE EXCEPTION 'request_conflict';
  END IF;

  -- Take the slot lock before any clock test.
  SELECT s.therapist_id, s.starts_at INTO v_therapist_id, v_starts_at
  FROM therapy_private.slots s
  WHERE s.id = p_slot_id
  FOR UPDATE;

  IF NOT FOUND OR v_starts_at <= pg_catalog.clock_timestamp() THEN
    RAISE EXCEPTION 'slot_unavailable';
  END IF;

  -- Share-lock the therapist so verification cannot be revoked under this booking.
  SELECT m.verified, m.role INTO v_verified, v_therapist_role
  FROM therapy_private.members m
  WHERE m.user_id = v_therapist_id
  FOR SHARE;

  IF v_therapist_role IS DISTINCT FROM 'therapist' OR v_verified IS NOT TRUE THEN
    RAISE EXCEPTION 'slot_unavailable';
  END IF;

  -- Recheck the clock after slot and therapist lock waits.
  IF v_starts_at <= pg_catalog.clock_timestamp() THEN
    RAISE EXCEPTION 'slot_unavailable';
  END IF;

  INSERT INTO therapy_private.appointments (slot_id, client_id, request_id)
  VALUES (p_slot_id, v_uid, p_request_id)
  ON CONFLICT (slot_id) WHERE cancelled_at IS NULL DO NOTHING
  RETURNING id INTO v_id;

  IF v_id IS NULL THEN
    RAISE EXCEPTION 'slot_unavailable';
  END IF;

  RETURN v_id;
END;
$$;

CREATE FUNCTION public.therapy_cancel(p_appointment_id uuid, p_reason text)
RETURNS uuid
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  v_uid uuid := auth.uid();
  v_role text;
  v_cancelled_at timestamptz;
  v_reason text;
BEGIN
  IF v_uid IS NULL THEN
    RAISE EXCEPTION 'not_authenticated' USING ERRCODE = '28000';
  END IF;

  SELECT m.role INTO v_role
  FROM therapy_private.members m
  WHERE m.user_id = v_uid
  FOR UPDATE;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'not_authorized' USING ERRCODE = '42501';
  END IF;

  -- Authorize in the predicate so an unrelated row is never locked.
  SELECT a.cancelled_at
  INTO v_cancelled_at
  FROM therapy_private.appointments a
  JOIN therapy_private.slots s ON s.id = a.slot_id
  WHERE a.id = p_appointment_id
    AND (
      v_role = 'admin'
      OR (v_role = 'client' AND a.client_id = v_uid)
      OR (v_role = 'therapist' AND s.therapist_id = v_uid)
    )
  FOR UPDATE OF a;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'appointment_not_found';
  END IF;

  v_reason := pg_catalog.btrim(p_reason, E' \t\n\r\f\v');
  IF p_reason IS NULL
     OR v_reason = ''
     OR pg_catalog.char_length(v_reason) > 256 THEN
    RAISE EXCEPTION 'invalid_reason' USING ERRCODE = '22023';
  END IF;

  IF v_cancelled_at IS NOT NULL THEN
    RETURN p_appointment_id;
  END IF;

  UPDATE therapy_private.appointments
  SET cancelled_at = pg_catalog.clock_timestamp(),
      cancel_reason = v_reason
  WHERE id = p_appointment_id;

  RETURN p_appointment_id;
END;
$$;

CREATE FUNCTION public.therapy_appointments()
RETURNS TABLE (
  appointment_id uuid,
  slot_id uuid,
  client_id uuid,
  therapist_id uuid,
  starts_at timestamptz,
  ends_at timestamptz,
  created_at timestamptz,
  cancelled_at timestamptz,
  cancel_reason text
)
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  v_uid uuid := auth.uid();
  v_role text;
BEGIN
  IF v_uid IS NULL THEN
    RAISE EXCEPTION 'not_authenticated' USING ERRCODE = '28000';
  END IF;

  SELECT m.role INTO v_role
  FROM therapy_private.members m
  WHERE m.user_id = v_uid;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'not_authorized' USING ERRCODE = '42501';
  END IF;

  RETURN QUERY
  SELECT a.id, a.slot_id, a.client_id, s.therapist_id,
         s.starts_at, s.ends_at, a.created_at, a.cancelled_at, a.cancel_reason
  FROM therapy_private.appointments a
  JOIN therapy_private.slots s ON s.id = a.slot_id
  WHERE v_role = 'admin'
     OR (v_role = 'client' AND a.client_id = v_uid)
     OR (v_role = 'therapist' AND s.therapist_id = v_uid)
  ORDER BY s.starts_at, a.id;
END;
$$;

CREATE FUNCTION public.therapy_availability(p_therapist_id uuid, p_day date)
RETURNS TABLE (
  slot_id uuid,
  starts_at timestamptz,
  ends_at timestamptz
)
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  v_uid uuid := auth.uid();
  v_day_start timestamptz;
  v_day_end timestamptz;
BEGIN
  IF v_uid IS NULL THEN
    RAISE EXCEPTION 'not_authenticated' USING ERRCODE = '28000';
  END IF;
  IF NOT EXISTS (
    SELECT 1 FROM therapy_private.members m WHERE m.user_id = v_uid
  ) THEN
    RAISE EXCEPTION 'not_authorized' USING ERRCODE = '42501';
  END IF;
  IF p_therapist_id IS NULL OR p_day IS NULL THEN
    RAISE EXCEPTION 'invalid_input' USING ERRCODE = '22023';
  END IF;

  IF NOT EXISTS (
    SELECT 1
    FROM therapy_private.members m
    WHERE m.user_id = p_therapist_id
      AND m.role = 'therapist'
      AND m.verified
  ) THEN
    RETURN;
  END IF;

  v_day_start := p_day::timestamp AT TIME ZONE 'UTC';
  v_day_end := (p_day + 1)::timestamp AT TIME ZONE 'UTC';

  RETURN QUERY
  SELECT s.id, s.starts_at, s.ends_at
  FROM therapy_private.slots s
  WHERE s.therapist_id = p_therapist_id
    AND s.starts_at >= v_day_start
    AND s.starts_at < v_day_end
    AND s.starts_at > pg_catalog.statement_timestamp()
    AND NOT EXISTS (
      SELECT 1
      FROM therapy_private.appointments a
      WHERE a.slot_id = s.id
        AND a.cancelled_at IS NULL
    )
  ORDER BY s.starts_at, s.id;
END;
$$;

REVOKE ALL ON FUNCTION public.therapy_book(uuid, uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.therapy_cancel(uuid, text) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.therapy_appointments() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.therapy_availability(uuid, date) FROM PUBLIC, anon, authenticated;

GRANT EXECUTE ON FUNCTION public.therapy_book(uuid, uuid) TO authenticated;
GRANT EXECUTE ON FUNCTION public.therapy_cancel(uuid, text) TO authenticated;
GRANT EXECUTE ON FUNCTION public.therapy_appointments() TO authenticated;
GRANT EXECUTE ON FUNCTION public.therapy_availability(uuid, date) TO authenticated;

COMMIT;
