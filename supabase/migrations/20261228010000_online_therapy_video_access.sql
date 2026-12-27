BEGIN;

CREATE TABLE therapy_private.video_access_grants (
  id uuid PRIMARY KEY DEFAULT pg_catalog.gen_random_uuid(),
  appointment_id uuid NOT NULL REFERENCES therapy_private.appointments (id),
  participant_id uuid NOT NULL REFERENCES therapy_private.members (user_id),
  expires_at timestamptz NOT NULL,
  UNIQUE (appointment_id, participant_id)
);

ALTER TABLE therapy_private.video_access_grants ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON TABLE therapy_private.video_access_grants FROM PUBLIC, anon, authenticated;

CREATE FUNCTION public.therapy_issue_video_access(p_appointment_id uuid)
RETURNS TABLE (grant_id uuid, expires_at timestamptz)
LANGUAGE plpgsql SECURITY DEFINER SET search_path = ''
AS $$
DECLARE
  v_uid uuid := auth.uid();
  v_role text;
  v_end timestamptz;
  v_now timestamptz;
BEGIN
  IF v_uid IS NULL THEN
    RAISE EXCEPTION 'not_authenticated' USING ERRCODE = '28000';
  END IF;
  IF p_appointment_id IS NULL THEN
    RAISE EXCEPTION 'invalid_input' USING ERRCODE = '22023';
  END IF;
  SELECT m.role INTO v_role FROM therapy_private.members AS m
    WHERE m.user_id = v_uid FOR SHARE;
  IF NOT FOUND THEN
    RAISE EXCEPTION 'not_authorized' USING ERRCODE = '42501';
  END IF;
  SELECT s.ends_at INTO v_end
    FROM therapy_private.appointments AS a
    JOIN therapy_private.slots AS s ON s.id = a.slot_id
    WHERE a.id = p_appointment_id AND a.cancelled_at IS NULL
      AND ((v_role = 'client' AND a.client_id = v_uid)
        OR (v_role = 'therapist' AND s.therapist_id = v_uid))
    FOR UPDATE OF a FOR SHARE OF s;
  IF NOT FOUND THEN
    RAISE EXCEPTION 'appointment_not_found' USING ERRCODE = 'P0001';
  END IF;
  v_now := pg_catalog.clock_timestamp();
  IF v_end <= v_now THEN
    RAISE EXCEPTION 'appointment_not_found' USING ERRCODE = 'P0001';
  END IF;
  RETURN QUERY
    INSERT INTO therapy_private.video_access_grants AS grant_row (appointment_id, participant_id, expires_at)
    VALUES (p_appointment_id, v_uid, LEAST(v_end, v_now + interval '5 minutes'))
    ON CONFLICT (appointment_id, participant_id) DO UPDATE
      SET id = CASE WHEN grant_row.expires_at <= v_now THEN pg_catalog.gen_random_uuid() ELSE grant_row.id END,
          expires_at = CASE WHEN grant_row.expires_at <= v_now THEN EXCLUDED.expires_at
                            ELSE LEAST(grant_row.expires_at, EXCLUDED.expires_at) END
    RETURNING grant_row.id, grant_row.expires_at;
END;
$$;

CREATE FUNCTION public.therapy_validate_video_access(p_grant_id uuid)
RETURNS boolean
LANGUAGE plpgsql SECURITY DEFINER SET search_path = ''
AS $$
DECLARE
  v_uid uuid := auth.uid();
  v_role text;
  v_expiry timestamptz;
  v_end timestamptz;
BEGIN
  IF v_uid IS NULL THEN
    RAISE EXCEPTION 'not_authenticated' USING ERRCODE = '28000';
  END IF;
  IF p_grant_id IS NULL THEN
    RAISE EXCEPTION 'invalid_input' USING ERRCODE = '22023';
  END IF;
  SELECT m.role INTO v_role FROM therapy_private.members AS m
    WHERE m.user_id = v_uid FOR SHARE;
  IF NOT FOUND THEN
    RAISE EXCEPTION 'not_authorized' USING ERRCODE = '42501';
  END IF;
  SELECT g.expires_at, s.ends_at INTO v_expiry, v_end
    FROM therapy_private.video_access_grants AS g
    JOIN therapy_private.appointments AS a ON a.id = g.appointment_id
    JOIN therapy_private.slots AS s ON s.id = a.slot_id
    WHERE g.id = p_grant_id AND g.participant_id = v_uid
      AND a.cancelled_at IS NULL
      AND ((v_role = 'client' AND a.client_id = v_uid)
        OR (v_role = 'therapist' AND s.therapist_id = v_uid))
    FOR UPDATE OF a FOR SHARE OF s;
  IF NOT FOUND THEN
    RAISE EXCEPTION 'appointment_not_found' USING ERRCODE = 'P0001';
  END IF;
  IF v_expiry <= pg_catalog.clock_timestamp() OR v_end <= pg_catalog.clock_timestamp() THEN
    RAISE EXCEPTION 'appointment_not_found' USING ERRCODE = 'P0001';
  END IF;
  RETURN true;
END;
$$;

REVOKE ALL ON FUNCTION public.therapy_issue_video_access(uuid) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.therapy_validate_video_access(uuid) FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.therapy_issue_video_access(uuid) TO authenticated;
GRANT EXECUTE ON FUNCTION public.therapy_validate_video_access(uuid) TO authenticated;

COMMIT;
