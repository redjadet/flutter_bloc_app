# Online Therapy API

NestJS accepts the user's Supabase session, validates it with Auth and calls
PostgREST as that same user. The database enforces roles, ownership, replay and
slot uniqueness. Refer to the [HTTP contract](openapi.yaml) and
[Flutter walkthrough](../../docs/online_therapy_demo/README.md#connected-booking).

## Run locally

Use Node.js 22 and a dedicated local Supabase project. Apply the three Online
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

## Verify

`npm test` builds TypeScript and exercises the API over loopback HTTP.
Its Supabase transport fixture simulates Auth and PostgREST. The
[PostgreSQL tests](../../docs/online_therapy_demo/README.md#local-database-test)
exercise the SQL separately using real restricted-role database connections.

Build the container from this directory with
`docker build -t online-therapy-demo .`. The service starts as the Node image's
unprivileged user. Supply runtime configuration through deployment settings.
For a host-local Supabase stack, run the API directly on the host so its
loopback URL resolves to the correct stack.

The [workflow](../../.github/workflows/online_therapy.yml) runs the local HTTP
and PostgreSQL tests for changes to this backend. For any hosted environment,
validate the same requests against the actual Auth and PostgREST endpoints
before deploying.
