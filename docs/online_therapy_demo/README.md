# Online Therapy Demo

The Online Therapy Demo has a deterministic interview walkthrough and an
opt-in booking screen backed by NestJS and Supabase. Both use synthetic data.
The connected screen lists therapists, shows available slots, and books,
lists and cancels appointments, and lets participants exchange messages on
active appointments. Both flows include a simulated call demo.

This is a demo, not a compliance claim. It is built to show product thinking,
mobile UX, clean architecture, failure handling, and the path to a real
backend/video provider.

## How to open

- From the app: open the demo entry labelled **Online Therapy Demo**.
- Direct route: `/online-therapy-demo`.

Route map:

| Area | Route | Purpose |
| --- | --- | --- |
| Landing | `/online-therapy-demo` | Sign in, select role, open controls |
| Controls | `/online-therapy-demo/controls` | Network and failure injection |
| Client hub | `/online-therapy-demo/client` | Client navigation |
| Client therapists | `/online-therapy-demo/client/therapists` | Browse verified therapists |
| Client detail | `/online-therapy-demo/client/therapists/:therapistId` | Pick therapist and slot |
| Client booking | `/online-therapy-demo/client/booking/confirm` | Confirm selected slot |
| Client appointments | `/online-therapy-demo/client/appointments` | View/cancel appointments |
| Client messaging | `/online-therapy-demo/client/messaging` | Conversation and retry flow |
| Client call | `/online-therapy-demo/client/call` | Pre-call, join, fallback states |
| Therapist hub | `/online-therapy-demo/therapist` | Therapist navigation |
| Therapist appointments | `/online-therapy-demo/therapist/appointments` | Therapist appointment list |
| Therapist messaging | `/online-therapy-demo/therapist/messaging` | Same messaging surface |
| Therapist call | `/online-therapy-demo/therapist/call` | Same call surface |
| Admin hub | `/online-therapy-demo/admin` | Admin navigation |
| Admin verification | `/online-therapy-demo/admin/verification` | Approve pending therapists |
| Admin audit | `/online-therapy-demo/admin/audit` | Audit/event proof |

Auth note:

- Admin routes are **auth-gated** at the router layer (deep-link safe). If user is signed out, navigation redirects to `/auth` first.

## Demo script (fast)

1. Open `/online-therapy-demo`.
2. Keep the default email or type a demo email, then sign in.
3. Run the **Client** flow:
   - open therapists,
   - choose a verified therapist,
   - select a slot,
   - confirm booking,
   - open appointments,
   - open messaging,
   - open call.
4. Open **Controls** and switch mode to `messageFailure`; send a message, show
   `failed`, then retry and show `sent`.
5. Switch mode to `callFailure`; open the call flow and show the join failure
   fallback.
6. Switch role to **Therapist** and show the appointment/messaging surfaces.
7. Switch role to **Admin**, approve a pending therapist, then show the audit
   feed.

Use `normal` mode before the main walkthrough. Use `slow`, `offline`,
`messageFailure`, and `callFailure` only when deliberately proving failure UX.

## UI conventions

- **Time formatting**: appointment and slot times use device locale plus the
  user's 12/24h preference through `MaterialLocalizations` and
  `MediaQuery.alwaysUse24HourFormatOf`. Do not show raw ISO-8601 strings in
  demo UI.
- **Logged-out deep links**: role pages render a logged-out prompt and a single
  action back to the landing page.
- **Dynamic lists**: list builders snapshot Cubit state lists before
  `itemCount`/`itemBuilder` and guard stale indexes. `./bin/checklist` enforces
  this through `tool/check_live_state_list_indexing.sh`.
- **Controls access**: each role hub links back to Controls so failure modes are
  discoverable during a live walkthrough.

## Architecture (Clean + swappable backend)

| Layer | Path | Responsibility |
| --- | --- | --- |
| Routes | `apps/mobile/lib/app/router/routes_online_therapy_demo.dart` | Multiscreen route tree |
| Scope | `apps/mobile/lib/features/online_therapy_demo/presentation/online_therapy_demo_scope.dart` | Shared Cubit providers for the full route subtree |
| UI/Cubits | `apps/mobile/lib/features/online_therapy_demo/presentation/` | Screens, reusable views, state transitions, error mapping |
| Domain | `apps/mobile/lib/features/online_therapy_demo/domain/` | Entities and repository interfaces |
| Fake data | `apps/mobile/lib/features/online_therapy_demo/data/fake/` | Deterministic REST-like fake API and repository adapters |
| DI | `apps/mobile/lib/app/composition/features/register_online_therapy_demo_services.dart` | Registers fake implementations behind domain interfaces |

Important routing invariant: demo Cubits live in `OnlineTherapyDemoScope`, the
builder for the demo `ShellRoute`. Child screens must read the shared Cubits
from this scope; they must not create new demo Cubits per screen.

## Failure injection (demo-friendly)

The demo is designed to *prove* failure handling in a deterministic way:

- **`normal`**: baseline success
- **`slow`**: controlled delay so loading states are visible
- **`offline`**: throws `StateError('Offline')` to exercise user-friendly error UIs
- **`messageFailure`**: first send becomes `failed`, retry becomes `sent`
- **`callFailure`**: video join becomes `failed` and shows fallback UI

Failure modes are stateful in the fake API and are intentionally deterministic.
They are for demo proof, widget tests, and agent validation; they are not a
replacement for real network chaos testing.

## Security / privacy notes (demo claims)

- **PII minimization**: UI shows masked email (no raw email/phone); message bodies are plain text demo content only.
- **RBAC proof**: fake API enforces role checks for admin-only operations (pending/approve therapist).
- **Logout cleanup (concept)**: demo treats logout as session/token reset.
- **Transport / storage (concept)**: production expectations are TLS + secure storage (Keychain/Keystore) + backend-side RBAC + audit logging.
- **No over-claim**: this demo does not claim production-grade compliance or E2E encryption; it shows boundaries and upgrade path.

## Video provider note

This demo currently ships **simulation-first** for stability and time-to-demo.
Real provider integration, such as Jitsi, Agora, or Twilio, is intentionally
outside the core demo loop unless it is stable and low-noise. See
[`video_stack_comparison.md`](video_stack_comparison.md).

## Connected booking

Use an isolated local Supabase stack with Auth and PostgREST. Apply the
[booking](../../supabase/migrations/20261227120500_online_therapy_booking.sql),
[directory](../../supabase/migrations/20261227122000_online_therapy_therapist_directory.sql),
[admin audit](../../supabase/migrations/20261227123500_online_therapy_admin_audit.sql),
[messaging](../../supabase/migrations/20261227221700_online_therapy_messaging.sql),
and [video access](../../supabase/migrations/20261228010000_online_therapy_video_access.sql)
migrations in that order. Start with a fresh local project so this demo has
its own users and tables. Use the synthetic seed in the
[backend setup](../../backend/online-therapy/README.md).

Start NestJS on the host and run Flutter with the existing `SUPABASE_URL` and
`SUPABASE_ANON_KEY` defines for that stack. Set
`--dart-define=THERAPY_API_ORIGIN=http://127.0.0.1:3001` for a desktop or
simulator that can reach the host loopback. For a device on another host, the
backend origin needs HTTPS. For Flutter web, configure `THERAPY_WEB_ORIGIN`
with the exact web app origin. Flutter verifies its account with the existing
Supabase sign-in page and sends the account's session to NestJS.

Open **Connected booking demo** from the demo landing screen. Sign in as a
synthetic client, choose the therapist, select the seeded date in UTC, then
book and cancel a time. The date selector groups slots by UTC day and shows
the appointment time in the device's local time zone. Switch to the therapist
account to check the appointment list for that role.

On an active appointment, select **Messages** from either participant account.
The thread opens with the latest 50 messages. Refresh to see new replies.
An unconfirmed send can be retried with its original key. The server closes
the thread when the appointment is cancelled. A new booking creates a new
thread. The signed-in account owns the open thread and its draft.

Select the call icon on a confirmed appointment to open the simulated call.
Creating a session requests an account-bound grant. Joining validates that
grant against the server. Cancellation, expiry, or loss of access rejects the
request. The camera and microphone controls simulate permission choices.

Sign in with the synthetic administrator to see **Appointments**,
**Therapist verification**, and **Audit feed** in the connected screen.
Verify or revoke a therapist in the verification tab. The page refreshes the
server state and audit history after the request. The audit feed shows the
event type, its local time and the therapist when available. If the server
denies administrator access, the page clears the data and removes the tabs.

## Booking database

The [booking migration](../../supabase/migrations/20261227120500_online_therapy_booking.sql)
provides the PostgreSQL contract for connected mode. The original walkthrough
runs against its deterministic fake API.

Use synthetic data only. A trusted fixture provisions members and slots.
The caller's identity comes from `auth.uid()`. The four functions below
require the `authenticated` role and a private membership. Clients have
no direct table access.

| RPC | Behavior |
| --- | --- |
| `therapy_availability(therapist, day)` | Lists free future slots for a verified therapist on a UTC calendar day. |
| `therapy_book(slot, request)` | A client submits two UUIDs. Retrying the same request returns the original ID, including after cancellation. Reusing it for a different slot raises `request_conflict`. |
| `therapy_appointments()` | Returns the caller's appointments according to their current role. Admins can list all demo appointments. |
| `therapy_cancel(appointment, reason)` | The owning client, assigned therapist or an admin can cancel. The first reason is retained. A replay cannot free a later booking. |
| `therapy_me()` and `therapy_therapists()` | Returns the caller's current demo role and the verified therapist directory. |
| `therapy_verification_candidates()` and `therapy_set_therapist_verified(therapist, verified)` | Lists verification candidates and changes verification for an administrator. |
| `therapy_audit()` | An administrator can see up to 100 recent booking, cancellation and verification events. |

An exclusion constraint prevents overlapping slots for a therapist.
A partial unique index allows only one active appointment per slot.
Availability is a snapshot. Refresh it after `slot_unavailable`. Reconcile
the returned ID against the appointment list after an ambiguous retry.

### Local database test

Run from the repository root with PostgreSQL 17 including `btree_gist`,
Node.js 22 and npm. Use a **fresh, disposable cluster** for each run. The
[test](../../supabase/tests/online_therapy_booking.test.cjs) creates roles, an Auth identity
fixture and synthetic bookings. It uses separate Unix socket connections
and exercises the RPCs as restricted roles. Authentication by the hosted
Supabase service and HTTP transport require separate integration tests.

```bash
(
  set -eu
  scratch="$(mktemp -d /tmp/therapy-test.XXXXXXXX)"
  npm install --prefix "$scratch" --no-save --no-package-lock --ignore-scripts pg@8.23.1
  initdb --locale=C -E UTF8 --auth-local=trust --auth-host=reject -U postgres -D "$scratch/db"
  pg_ctl -D "$scratch/db" -l "$scratch/server.log" -o "-c listen_addresses='' -k $scratch -p 54789" -w start
  trap 'pg_ctl -D "$scratch/db" -m fast -w stop' EXIT
  NODE_PATH="$scratch/node_modules" THERAPY_TEST_SOCKET="$scratch" \
    node --test supabase/tests/online_therapy_booking.test.cjs
)
```

The server stops on exit. The temporary directory retains the test data
and server log for inspection.

## Validation

For online therapy changes, run the focused suite first:

```bash
cd apps/mobile
flutter analyze lib/features/online_therapy_demo lib/app/router/routes_online_therapy_demo.dart lib/app/composition/features/register_online_therapy_demo_services.dart test/features/online_therapy_demo
flutter test test/features/online_therapy_demo
cd ../..
npx markdownlint-cli2 docs/online_therapy_demo/README.md docs/online_therapy_demo/video_stack_comparison.md
```

Before calling broader work done, run the repo checklist:

```bash
./bin/checklist
```

For local iteration where coverage is not needed:

```bash
CHECKLIST_RUN_COVERAGE=0 ./bin/checklist
```

## Connected roadmap

The connected mobile screen covers booking, therapist verification, the
administrator audit feed, participant messaging and simulated call access.
The booking, messaging and simulated call paths passed the
[local live checks](../../backend/online-therapy/README.md#test-with-a-real-local-auth-session).
Before a hosted rollout, repeat the checks on the staging gateway, verify a
signed device build, set audit retention, and record rollback and monitoring
steps.
