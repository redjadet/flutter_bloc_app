-- Disposable local project only. Run this script solely against a throwaway local database.
-- Users must already exist in the dedicated local Supabase Auth project.
-- Required psql variables: client_id, therapist_id, admin_id.
-- Synthetic test data only. Does not modify auth.users.

\set ON_ERROR_STOP on

BEGIN;

CREATE TEMP TABLE seed_local_fixture (
  client_id uuid NOT NULL,
  therapist_id uuid NOT NULL,
  admin_id uuid NOT NULL
) ON COMMIT DROP;

INSERT INTO seed_local_fixture (client_id, therapist_id, admin_id)
VALUES (:'client_id'::uuid, :'therapist_id'::uuid, :'admin_id'::uuid);

DO $$
DECLARE
  fixture seed_local_fixture%ROWTYPE;
  matched_users integer;
BEGIN
  SELECT * INTO fixture FROM seed_local_fixture;

  IF inet_server_addr() IS NOT NULL
     AND inet_server_addr() <> '127.0.0.1'::inet
     AND inet_server_addr() <> '::1'::inet THEN
    RAISE EXCEPTION 'seed-local.sql aborted: connection is not local';
  END IF;

  IF current_database() IS DISTINCT FROM 'postgres' THEN
    RAISE EXCEPTION 'seed-local.sql aborted: database must be postgres';
  END IF;

  IF fixture.client_id = fixture.therapist_id
     OR fixture.client_id = fixture.admin_id
     OR fixture.therapist_id = fixture.admin_id THEN
    RAISE EXCEPTION 'seed-local.sql aborted: client_id, therapist_id, and admin_id must be distinct';
  END IF;

  SELECT count(*)
    INTO matched_users
  FROM auth.users AS u
  WHERE u.id IN (fixture.client_id, fixture.therapist_id, fixture.admin_id)
    AND u.email IS NOT NULL
    AND right(lower(u.email), char_length('@example.test')) = '@example.test';

  IF matched_users <> 3 THEN
    RAISE EXCEPTION 'seed-local.sql aborted: auth.users must contain the three identified example.test users';
  END IF;
END;
$$;

INSERT INTO therapy_private.members (user_id, role, verified)
SELECT client_id, 'client', false
FROM seed_local_fixture
ON CONFLICT DO NOTHING;

INSERT INTO therapy_private.members (user_id, role, verified)
SELECT therapist_id, 'therapist', true
FROM seed_local_fixture
ON CONFLICT DO NOTHING;

INSERT INTO therapy_private.members (user_id, role, verified)
SELECT admin_id, 'admin', false
FROM seed_local_fixture
ON CONFLICT DO NOTHING;

DO $$
DECLARE
  fixture seed_local_fixture%ROWTYPE;
  bad_roles integer;
  present_roles integer;
BEGIN
  SELECT * INTO fixture FROM seed_local_fixture;

  SELECT count(*)
    INTO bad_roles
  FROM therapy_private.members AS m
  WHERE (m.user_id = fixture.client_id AND m.role IS DISTINCT FROM 'client')
     OR (m.user_id = fixture.therapist_id AND m.role IS DISTINCT FROM 'therapist')
     OR (m.user_id = fixture.admin_id AND m.role IS DISTINCT FROM 'admin');

  IF bad_roles <> 0 THEN
    RAISE EXCEPTION 'seed-local.sql aborted: existing membership role does not match the expected role';
  END IF;

  SELECT count(*)
    INTO present_roles
  FROM therapy_private.members AS m
  WHERE m.user_id IN (fixture.client_id, fixture.therapist_id, fixture.admin_id);

  IF present_roles <> 3 THEN
    RAISE EXCEPTION 'seed-local.sql aborted: expected membership rows are missing';
  END IF;
END;
$$;

INSERT INTO therapy_private.therapist_profiles (user_id, title, specialties, languages, bio, rating)
SELECT
  therapist_id,
  'Local Test Therapist',
  ARRAY['stress', 'sleep']::text[],
  ARRAY['en']::text[],
  'Synthetic local fixture profile for disposable testing. Not a real person.',
  0
FROM seed_local_fixture
ON CONFLICT DO NOTHING;

INSERT INTO therapy_private.slots (id, therapist_id, starts_at, ends_at)
SELECT
  gen_random_uuid(),
  f.therapist_id,
  slot.starts_at,
  slot.starts_at + interval '50 minutes'
FROM seed_local_fixture AS f
CROSS JOIN (
  SELECT
    (
      (
        ((CURRENT_TIMESTAMP AT TIME ZONE 'UTC')::date + g.day_offset)
        + t.slot_time
      ) AT TIME ZONE 'UTC'
    ) AS starts_at
  FROM generate_series(1, 3) AS g(day_offset)
  CROSS JOIN (VALUES (time '10:00'), (time '11:00')) AS t(slot_time)
) AS slot
WHERE slot.starts_at > CURRENT_TIMESTAMP
ON CONFLICT DO NOTHING;

SELECT
  f.therapist_id AS directory_id,
  COALESCE(
    ARRAY(
      SELECT DISTINCT (s.starts_at AT TIME ZONE 'UTC')::date
      FROM therapy_private.slots AS s
      WHERE s.therapist_id = f.therapist_id
        AND s.starts_at > CURRENT_TIMESTAMP
      ORDER BY 1
    ),
    ARRAY[]::date[]
  ) AS available_dates
FROM seed_local_fixture AS f;

COMMIT;
