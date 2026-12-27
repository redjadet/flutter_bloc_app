BEGIN;

CREATE TABLE therapy_private.therapist_profiles (
  user_id uuid PRIMARY KEY REFERENCES therapy_private.members (user_id),
  title text NOT NULL,
  specialties text[] NOT NULL DEFAULT '{}',
  languages text[] NOT NULL DEFAULT '{}',
  bio text NOT NULL DEFAULT '',
  rating numeric(3, 2) NOT NULL DEFAULT 0,
  CONSTRAINT therapist_profiles_title_nonempty
    CHECK (char_length(btrim(title)) >= 1),
  CONSTRAINT therapist_profiles_title_bounded
    CHECK (char_length(title) <= 120),
  CONSTRAINT therapist_profiles_bio_bounded
    CHECK (char_length(bio) <= 2000),
  CONSTRAINT therapist_profiles_rating_bounded
    CHECK (rating >= 0 AND rating <= 5)
);

REVOKE ALL ON SCHEMA therapy_private FROM PUBLIC, anon, authenticated;
REVOKE ALL ON TABLE therapy_private.therapist_profiles FROM PUBLIC, anon, authenticated;
ALTER TABLE therapy_private.therapist_profiles ENABLE ROW LEVEL SECURITY;

CREATE FUNCTION public.therapy_me()
RETURNS TABLE (
  id uuid,
  role text
)
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  v_uid uuid;
  v_role text;
BEGIN
  v_uid := auth.uid();
  IF v_uid IS NULL THEN
    RAISE EXCEPTION 'not_authenticated' USING ERRCODE = '28000';
  END IF;

  SELECT m.role
    INTO v_role
    FROM therapy_private.members AS m
   WHERE m.user_id = v_uid;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'not_authorized' USING ERRCODE = '42501';
  END IF;

  id := v_uid;
  role := v_role;
  RETURN NEXT;
END;
$$;

CREATE FUNCTION public.therapy_therapists()
RETURNS TABLE (
  id uuid,
  user_id uuid,
  title text,
  specialties text[],
  languages text[],
  bio text,
  rating numeric,
  is_verified boolean
)
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  v_uid uuid;
BEGIN
  v_uid := auth.uid();
  IF v_uid IS NULL THEN
    RAISE EXCEPTION 'not_authenticated' USING ERRCODE = '28000';
  END IF;

  IF NOT EXISTS (
    SELECT 1
      FROM therapy_private.members AS m
     WHERE m.user_id = v_uid
  ) THEN
    RAISE EXCEPTION 'not_authorized' USING ERRCODE = '42501';
  END IF;

  RETURN QUERY
  SELECT
    p.user_id,
    p.user_id,
    p.title,
    p.specialties,
    p.languages,
    p.bio,
    p.rating,
    m.verified
  FROM therapy_private.therapist_profiles AS p
  INNER JOIN therapy_private.members AS m
    ON m.user_id = p.user_id
  WHERE m.role = 'therapist'
    AND m.verified IS TRUE
  ORDER BY p.title, p.user_id;
END;
$$;

REVOKE ALL ON FUNCTION public.therapy_me() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.therapy_therapists() FROM PUBLIC, anon, authenticated;
GRANT EXECUTE ON FUNCTION public.therapy_me() TO authenticated;
GRANT EXECUTE ON FUNCTION public.therapy_therapists() TO authenticated;

COMMIT;
