BEGIN;

CREATE TABLE therapy_private.appointment_messages (
  id uuid PRIMARY KEY DEFAULT pg_catalog.gen_random_uuid(),
  appointment_id uuid NOT NULL REFERENCES therapy_private.appointments (id),
  sender_id uuid NOT NULL REFERENCES therapy_private.members (user_id),
  request_id uuid NOT NULL,
  body text NOT NULL,
  sent_at timestamptz NOT NULL DEFAULT pg_catalog.clock_timestamp(),
  CONSTRAINT appointment_messages_body_check CHECK (
    body = pg_catalog.btrim(body, E'\040\011\012\015\014\013')
    AND pg_catalog.char_length(body) BETWEEN 1 AND 2000
  ),
  CONSTRAINT appointment_messages_receipt_key UNIQUE (appointment_id, sender_id, request_id)
);

CREATE INDEX appointment_messages_appointment_sent_idx
  ON therapy_private.appointment_messages (appointment_id, sent_at DESC, id DESC);

ALTER TABLE therapy_private.appointment_messages ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE therapy_private.appointment_messages FROM PUBLIC, anon, authenticated;

CREATE FUNCTION public.therapy_list_messages(
  p_appointment_id uuid,
  p_limit integer DEFAULT 50
)
RETURNS TABLE (
  id uuid,
  appointment_id uuid,
  sender_id uuid,
  body text,
  sent_at timestamptz
)
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  v_user_id uuid;
  v_role text;
BEGIN
  v_user_id := auth.uid();
  IF v_user_id IS NULL THEN
    RAISE EXCEPTION 'not_authenticated' USING ERRCODE = '28000';
  END IF;

  SELECT m.role
    INTO v_role
    FROM therapy_private.members AS m
   WHERE m.user_id = v_user_id;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'not_authorized' USING ERRCODE = '42501';
  END IF;

  IF p_appointment_id IS NULL
     OR p_limit IS NULL
     OR p_limit < 1
     OR p_limit > 100 THEN
    RAISE EXCEPTION 'invalid_input' USING ERRCODE = '22023';
  END IF;

  IF NOT EXISTS (
    SELECT 1
      FROM therapy_private.appointments AS a
      JOIN therapy_private.slots AS s
        ON s.id = a.slot_id
     WHERE a.id = p_appointment_id
       AND a.cancelled_at IS NULL
       AND (
         (v_role = 'client' AND a.client_id = v_user_id)
         OR (v_role = 'therapist' AND s.therapist_id = v_user_id)
       )
  ) THEN
    RAISE EXCEPTION 'appointment_not_found' USING ERRCODE = 'P0001';
  END IF;

  RETURN QUERY
  SELECT
    msg.id,
    msg.appointment_id,
    msg.sender_id,
    msg.body,
    msg.sent_at
  FROM therapy_private.appointment_messages AS msg
  WHERE msg.appointment_id = p_appointment_id
  ORDER BY msg.sent_at DESC, msg.id DESC
  LIMIT p_limit;
END;
$$;

CREATE FUNCTION public.therapy_send_message(
  p_appointment_id uuid,
  p_request_id uuid,
  p_body text
)
RETURNS uuid
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  v_user_id uuid;
  v_role text;
  v_body text;
  v_appointment_id uuid;
  v_existing_id uuid;
  v_existing_body text;
  v_message_id uuid;
BEGIN
  v_user_id := auth.uid();
  IF v_user_id IS NULL THEN
    RAISE EXCEPTION 'not_authenticated' USING ERRCODE = '28000';
  END IF;

  -- Same member-then-appointment lock order as cancellation.
  SELECT m.role
    INTO v_role
    FROM therapy_private.members AS m
   WHERE m.user_id = v_user_id
   FOR SHARE;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'not_authorized' USING ERRCODE = '42501';
  END IF;

  IF p_appointment_id IS NULL OR p_request_id IS NULL OR p_body IS NULL THEN
    RAISE EXCEPTION 'invalid_input' USING ERRCODE = '22023';
  END IF;

  -- Trim ASCII space, tab, LF, CR, FF, and VT only; keep interior characters.
  v_body := pg_catalog.btrim(p_body, E'\040\011\012\015\014\013');
  IF v_body = '' OR pg_catalog.char_length(v_body) > 2000 THEN
    RAISE EXCEPTION 'invalid_input' USING ERRCODE = '22023';
  END IF;

  -- Lock only this caller's active appointment. READ COMMITTED rechecks cancelled_at after a wait.
  SELECT a.id
    INTO v_appointment_id
    FROM therapy_private.appointments AS a
    JOIN therapy_private.slots AS s
      ON s.id = a.slot_id
   WHERE a.id = p_appointment_id
     AND a.cancelled_at IS NULL
     AND (
       (v_role = 'client' AND a.client_id = v_user_id)
       OR (v_role = 'therapist' AND s.therapist_id = v_user_id)
     )
   FOR UPDATE OF a;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'appointment_not_found' USING ERRCODE = 'P0001';
  END IF;

  -- Receipt replay is allowed only after the active-participant lock. Same body returns the stored id.
  SELECT msg.id, msg.body
    INTO v_existing_id, v_existing_body
    FROM therapy_private.appointment_messages AS msg
   WHERE msg.appointment_id = p_appointment_id
     AND msg.sender_id = v_user_id
     AND msg.request_id = p_request_id;

  IF FOUND THEN
    IF v_existing_body = v_body THEN
      RETURN v_existing_id;
    END IF;
    RAISE EXCEPTION 'request_conflict' USING ERRCODE = 'P0001';
  END IF;

  INSERT INTO therapy_private.appointment_messages (
    appointment_id,
    sender_id,
    request_id,
    body
  )
  VALUES (
    p_appointment_id,
    v_user_id,
    p_request_id,
    v_body
  )
  RETURNING id INTO v_message_id;

  RETURN v_message_id;
END;
$$;

REVOKE ALL ON FUNCTION public.therapy_list_messages(uuid, integer) FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.therapy_send_message(uuid, uuid, text) FROM PUBLIC, anon, authenticated;

GRANT EXECUTE ON FUNCTION public.therapy_list_messages(uuid, integer) TO authenticated;
GRANT EXECUTE ON FUNCTION public.therapy_send_message(uuid, uuid, text) TO authenticated;

COMMIT;
