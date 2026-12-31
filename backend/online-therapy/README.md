# Online Therapy API

NestJS accepts the user's Supabase session, validates it with Auth and calls
PostgREST as that same user. The database enforces roles, ownership, replay and
slot uniqueness. Refer to the [HTTP contract](openapi.yaml) and
[Flutter walkthrough](../../docs/online_therapy_demo/README.md#connected-booking).
The [engineering walkthrough](../../docs/online_therapy_demo/engineering_walkthrough.md)
traces a booking across these boundaries.

## Run locally

Use Node.js 22 and a dedicated local Supabase project. Apply the Online
Therapy migrations in the order shown in the walkthrough. Export
`SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY` from that local project.
Use the project's publishable key. Set `THERAPY_WEB_ORIGIN` to the exact
Flutter web origin if needed. The default listener is `127.0.0.1:3001`.
Configure `PORT` and `HOST` when embedding the service in a local container.

```bash
npm ci --ignore-scripts
npm run build
npm start
```

Create three confirmed synthetic users in local Supabase Auth for the client,
therapist and administrator. Use email addresses under `example.test`. Use
the three auth user IDs with [seed-local.sql](seed-local.sql) to create demo
membership, a therapist profile and future slots. Run it against the isolated
local database with psql and pass `client_id`, `therapist_id` and
`admin_id` via `-v`. The script reports the therapist identifier and dates.
Keep sign-in details out of source control and captures.

The migration and seed target a disposable environment. Use synthetic data
throughout the app. The audit response includes event types and record IDs.
It excludes cancellation reasons and contact data.

After starting the API, check that the listener is reachable and rejects
anonymous requests. The command should return HTTP `401`.

```bash
curl --silent --show-error --output /dev/null --write-out '%{http_code}\n' http://127.0.0.1:3001/me
```

## Appointment messages

Use `GET /appointments/{id}/messages` to read the latest messages of an
active appointment. `limit` defaults to 50 and accepts at most 100. The
response is newest first. Post a JSON object with a `body` field to the
same path. Supply a UUID `Idempotency-Key`. Reusing the key with the same
trimmed body returns the original message ID. A different body returns
`409 request_conflict`.

Only the current client and assigned therapist can access messages.
Cancellation closes reading, sending and replay. A new booking for the same
slot has a separate history. The connected Flutter screen opens the latest
messages from an active appointment and reuses the original key when retrying
an unconfirmed send. Use synthetic message text during testing.

## Simulation video access

`POST /appointments/{id}/video-access` issues a grant for the signed-in
client or assigned therapist. It expires after five minutes or at the slot
end, whichever comes first. `POST /video-access/{id}/validate` validates it
for the same participant. Both calls reject a cancelled appointment. The
validation call also rejects an expired grant or an ended appointment.
Repeated requests reuse the participant's unexpired grant. Once it expires,
the next request replaces its ID and expiry in the same record.

The connected Flutter call flow issues a grant before preparing the simulated
session and validates it before joining. It clears the displayed session after
a failed request or when the expiry time passes on the device clock. The server
remains authoritative for access. These endpoints do not issue provider
credentials or control admission to a real video room.

## Verify

`npm test` builds TypeScript and exercises the API over loopback HTTP.
Its Supabase transport fixture simulates Auth and PostgREST. The
[PostgreSQL tests](../../docs/online_therapy_demo/README.md#local-database-test)
exercise the SQL separately using real restricted-role database connections.

### Test with a real local Auth session

The [booking smoke check](scripts/smoke-live.mjs) exports
`runBookingSmoke({apiOrigin, userA, userB, day})`. Call it with the NestJS
loopback origin, access tokens from two signed-in synthetic clients in the
local Supabase project, and a seeded UTC date as `YYYY-MM-DD`. Obtain the
tokens through Auth and pass them in memory. Add the second client to the
demo membership as a client in the disposable fixture before the test.

The check races both clients for the same slot, checks the winning client's
receipt and the other client's access, then cancels and rebooks the slot.
It also verifies that an anonymous request is rejected. Keep the audit
records from the test in the disposable fixture.

The same check passed against native Supabase Auth 2.200.0, PostgREST 14.18
and PostgreSQL 17.12 on macOS. A test bridge forwarded the local Supabase
`/auth/v1` and `/rest/v1` paths to the two services. Auth issued the tokens
and PostgREST verified them before running the database RPCs.

The [Flutter SDK smoke tests](../../apps/mobile/tool/online_therapy_live_smoke_test.dart)
sign in through Supabase and exercise the connected booking and messaging
repositories. Seed a second client as an outsider, with no involvement in
the appointment. Set these variables for the disposable fixture.

| Variable | Fixture value |
| --- | --- |
| `THERAPY_LIVE_SUPABASE_ORIGIN` | Local Supabase gateway origin with an explicit port |
| `THERAPY_LIVE_API_ORIGIN` | Local NestJS origin with an explicit port |
| `THERAPY_LIVE_PUBLISHABLE_KEY` | Local Supabase publishable key |
| `THERAPY_LIVE_EMAIL` and `THERAPY_LIVE_PASSWORD` | Synthetic client credentials for the local fixture |
| `THERAPY_LIVE_THERAPIST_EMAIL` and `THERAPY_LIVE_THERAPIST_PASSWORD` | Synthetic assigned therapist credentials |
| `THERAPY_LIVE_OUTSIDER_EMAIL` and `THERAPY_LIVE_OUTSIDER_PASSWORD` | Synthetic second client credentials |
| `THERAPY_LIVE_DAY` | Seeded UTC day in `YYYY-MM-DD` format |

From `apps/mobile`, run
`flutter test --no-pub tool/online_therapy_live_smoke_test.dart`. The checks
cover booking, listing, cancellation, availability, two-way messaging,
replay, participant video grants, outsider denial and access after cancellation
and rebooking. Widget tests cover rendering and account transitions separately.

Build the container from this directory with
`docker build -t online-therapy-demo .`. The service starts as the Node image's
unprivileged user. Supply runtime configuration through deployment settings.
For a host-local Supabase stack, run the API directly on the host so its
loopback URL resolves to the correct stack.

The [workflow](../../.github/workflows/online_therapy.yml) runs the local HTTP
and PostgreSQL tests for changes to this backend. For any hosted environment,
validate the same requests against the actual Auth and PostgREST endpoints
before deploying.
