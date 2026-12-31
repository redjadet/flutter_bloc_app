-- Additive audit and admin verification. Existing booking/cancel RPCs stay unchanged.
-- Assumes therapy_private.appointments, therapy_private.slots, and therapy_private.therapist_profiles(user_id, title, ...).
-- App API is append-only via revoked table privileges. Trusted cleanup can still delete rows.
-- Audit stores no cancel reason, contact, clinical data, or JWT. actor_id has no FK.

BEGIN;

CREATE TABLE therapy_private.audit_events (
  id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  occurred_at timestamptz NOT NULL DEFAULT now(),
  actor_id uuid NULL,
  event_kind text NOT NULL,
  appointment_id uuid NULL,
  therapist_id uuid NULL,
  verified boolean NULL,
  CONSTRAINT audit_events_event_kind_chk CHECK (
    event_kind IN (
      'booking_created',
      'booking_cancelled',
      'therapist_verification_changed'
    )
  )
);

COMMENT ON TABLE therapy_private.audit_events IS
  'Append-only audit. No cancel reason, contact, clinical data, or JWT.';

COMMENT ON COLUMN therapy_private.audit_events.actor_id IS
  'Nullable; no foreign key, so audit rows survive account removal.';

ALTER TABLE therapy_private.audit_events ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE therapy_private.audit_events FROM PUBLIC, anon, authenticated;
REVOKE ALL ON SEQUENCE therapy_private.audit_events_id_seq FROM PUBLIC, anon, authenticated;

CREATE FUNCTION therapy_private.audit_appointment_write()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  v_therapist_id uuid;
BEGIN
  SELECT s.therapist_id
    INTO v_therapist_id
  FROM therapy_private.slots AS s
  WHERE s.id = NEW.slot_id;

  IF TG_OP = 'INSERT' THEN
    INSERT INTO therapy_private.audit_events (
      actor_id, event_kind, appointment_id, therapist_id
    ) VALUES (
      auth.uid(), 'booking_created', NEW.id, v_therapist_id
    );
  ELSIF TG_OP = 'UPDATE'
    AND OLD.cancelled_at IS NULL
    AND NEW.cancelled_at IS NOT NULL THEN
    INSERT INTO therapy_private.audit_events (
      actor_id, event_kind, appointment_id, therapist_id
    ) VALUES (
      auth.uid(), 'booking_cancelled', NEW.id, v_therapist_id
    );
  END IF;

  RETURN NEW;
END;
$$;

REVOKE ALL ON FUNCTION therapy_private.audit_appointment_write() FROM PUBLIC, anon, authenticated;

CREATE TRIGGER audit_appointment_write
AFTER INSERT OR UPDATE OF cancelled_at ON therapy_private.appointments
FOR EACH ROW
EXECUTE FUNCTION therapy_private.audit_appointment_write();

CREATE FUNCTION public.therapy_set_therapist_verified(
  p_therapist_id uuid,
  p_verified boolean
)
RETURNS boolean
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  v_actor uuid;
  v_actor_role text;
  v_target_role text;
  v_current_verified boolean;
BEGIN
  v_actor := auth.uid();
  IF v_actor IS NULL THEN
    RAISE EXCEPTION 'not_authenticated' USING ERRCODE = '28000';
  END IF;

  SELECT m.role
    INTO v_actor_role
  FROM therapy_private.members AS m
  WHERE m.user_id = v_actor
  FOR UPDATE;

  IF v_actor_role IS DISTINCT FROM 'admin' THEN
    RAISE EXCEPTION 'not_authorized' USING ERRCODE = '42501';
  END IF;

  IF p_therapist_id IS NULL OR p_verified IS NULL THEN
    RAISE EXCEPTION 'invalid_input' USING ERRCODE = '22023';
  END IF;

  SELECT m.role, m.verified
    INTO v_target_role, v_current_verified
  FROM therapy_private.members AS m
  WHERE m.user_id = p_therapist_id
  FOR UPDATE;

  IF NOT FOUND OR v_target_role IS DISTINCT FROM 'therapist' THEN
    RAISE EXCEPTION 'therapist_not_found' USING ERRCODE = 'P0001';
  END IF;

  IF v_current_verified IS DISTINCT FROM p_verified THEN
    UPDATE therapy_private.members AS m
    SET verified = p_verified
    WHERE m.user_id = p_therapist_id;

    INSERT INTO therapy_private.audit_events (
      actor_id, event_kind, therapist_id, verified
    ) VALUES (
      v_actor, 'therapist_verification_changed', p_therapist_id, p_verified
    );
  END IF;

  RETURN p_verified;
END;
$$;

REVOKE ALL ON FUNCTION public.therapy_set_therapist_verified(uuid, boolean) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.therapy_set_therapist_verified(uuid, boolean) TO authenticated;

CREATE FUNCTION public.therapy_audit()
RETURNS TABLE (
  id bigint,
  occurred_at timestamptz,
  actor_id uuid,
  event_kind text,
  appointment_id uuid,
  therapist_id uuid,
  verified boolean
)
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  v_actor uuid;
  v_actor_role text;
BEGIN
  v_actor := auth.uid();
  IF v_actor IS NULL THEN
    RAISE EXCEPTION 'not_authenticated' USING ERRCODE = '28000';
  END IF;

  SELECT m.role
    INTO v_actor_role
  FROM therapy_private.members AS m
  WHERE m.user_id = v_actor;

  IF v_actor_role IS DISTINCT FROM 'admin' THEN
    RAISE EXCEPTION 'not_authorized' USING ERRCODE = '42501';
  END IF;

  RETURN QUERY
  SELECT
    e.id,
    e.occurred_at,
    e.actor_id,
    e.event_kind,
    e.appointment_id,
    e.therapist_id,
    e.verified
  FROM therapy_private.audit_events AS e
  ORDER BY e.id DESC
  LIMIT 100;
END;
$$;

REVOKE ALL ON FUNCTION public.therapy_audit() FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.therapy_audit() TO authenticated;

CREATE FUNCTION public.therapy_verification_candidates()
RETURNS TABLE (
  id uuid,
  title text,
  verified boolean
)
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  v_actor uuid;
  v_actor_role text;
BEGIN
  v_actor := auth.uid();
  IF v_actor IS NULL THEN
    RAISE EXCEPTION 'not_authenticated' USING ERRCODE = '28000';
  END IF;

  SELECT m.role
    INTO v_actor_role
  FROM therapy_private.members AS m
  WHERE m.user_id = v_actor;

  IF v_actor_role IS DISTINCT FROM 'admin' THEN
    RAISE EXCEPTION 'not_authorized' USING ERRCODE = '42501';
  END IF;

  RETURN QUERY
  SELECT
    m.user_id,
    p.title::text,
    m.verified
  FROM therapy_private.members AS m
  INNER JOIN therapy_private.therapist_profiles AS p
    ON p.user_id = m.user_id
  WHERE m.role = 'therapist'
  ORDER BY p.title, m.user_id;
END;
$$;

REVOKE ALL ON FUNCTION public.therapy_verification_candidates() FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.therapy_verification_candidates() TO authenticated;

COMMIT;
