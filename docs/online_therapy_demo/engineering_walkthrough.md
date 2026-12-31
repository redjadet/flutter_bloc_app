# Online Therapy full-stack mobile case study

A client books a therapist's available slot on a phone. The mobile app needs
to recover if the response drops, and the database needs to reject a second
client racing for the same time. Once either participant cancels, the
conversation and simulated call access must close.

This portfolio project uses synthetic accounts. The connected demo exercises
real authentication, API requests, and database writes in an isolated
environment. Calls simulate admission with a server-issued grant.

## Try the demo

For a quick walkthrough, open **Online Therapy Demo** and use the built-in
simulation. It runs without the therapy backend and provides deterministic
offline, send-retry, and call failure scenarios. [Simulation script](README.md#demo-script-fast)

For the connected walkthrough, provision the isolated backend and start the
mobile app with its two service origins. [Connected setup](README.md#connected-booking) · [API setup and synthetic seed](../../backend/online-therapy/README.md#run-locally)

1. Sign in as the synthetic client. Choose a verified therapist and reserve
   a slot. Open the appointment and send a message.
2. Sign in as the assigned therapist. Open the same appointment, read the
   message, and reply. Cancel the appointment.
3. Return as the client and refresh. Confirm that the appointment is
   cancelled and the active conversation and call actions are gone.

## Follow a booking

```mermaid
sequenceDiagram
    actor Client
    participant App as Flutter and Cubit
    participant API as NestJS
    participant Auth as Supabase Auth
    participant DB as PostgreSQL via PostgREST
    Client->>App: Book an available slot
    App->>API: POST /appointments with bearer token and request key
    API->>Auth: Verify the session
    Auth-->>API: Authenticated user
    API->>DB: Call therapy_book as the authenticated user
    DB->>DB: Check role and slot, then write or replay
    DB-->>API: Booking ID or conflict
    API-->>App: Receipt or HTTP 409
    App->>API: Reload appointments after a receipt
    App-->>Client: Render booking or recovery state
```

| Layer | What to inspect |
| --- | --- |
| Flutter | [Booking Cubit](../../apps/mobile/lib/features/online_therapy_demo/presentation/cubit/client_booking_cubit.dart) updates loading and error state. The [connected repository](../../apps/mobile/lib/features/online_therapy_demo/data/connected_therapy_repositories.dart) holds a request key through an uncertain write or receipt reload. |
| HTTP and identity | The [NestJS controller](../../backend/online-therapy/src/therapy.controller.ts) validates inputs. The [Supabase adapter](../../backend/online-therapy/src/supabase.ts) validates the session with Auth and forwards the original bearer token to PostgREST. [OpenAPI contract](../../backend/online-therapy/openapi.yaml) |
| PostgreSQL | [Booking RPCs](../../supabase/migrations/20261227120500_online_therapy_booking.sql) resolve identity with `auth.uid()`, serialize booking operations, and enforce one active booking per slot with a partial unique index. |
| Participant access | The [messaging migration](../../supabase/migrations/20261227221700_online_therapy_messaging.sql) locks the active appointment when sending. The [call access migration](../../supabase/migrations/20261228010000_online_therapy_video_access.sql) validates account-bound grants against the appointment's current state. |

### Decisions that shape failure behavior

- **Retry after an uncertain response.** The database stores a receipt keyed
  by client and request ID. A matching retry returns the same booking ID. A
  different slot with the same key returns HTTP 409. A slot list is a snapshot,
  so the API can also return HTTP 409 when another client books first.
- **Keep access checks at the database boundary.** Testing an authenticated
  session alone cannot establish appointment membership. The RPCs look up
  the caller's current role and participant relationship. Direct table access
  is revoked for client roles.
- **Clear state at account changes.** The connected route creates bindings
  for the current account and disposes them when the account changes. The
  [widget tests](../../apps/mobile/test/features/online_therapy_demo/connected_therapy_page_test.dart)
  cover account changes and access failure.

## Verification

For a first pass, use a bootstrapped workspace and Node.js 22. These commands
run the Flutter and HTTP suites without a Supabase account or backend credentials.
The NestJS tests use an HTTP fixture for the upstream services.

```bash
(cd apps/mobile && flutter test --no-pub test/features/online_therapy_demo test/app/utils/cubit_async_operations_test.dart)
(cd backend/online-therapy && npm ci --ignore-scripts && npm test)
```

| Evidence | Scope and result |
| --- | --- |
| [Flutter and repository CI](https://github.com/redjadet/flutter_bloc_app/actions/runs/52759942285) | On `be1d54c8`, 123 Flutter tests passed locally. The GitHub build and integration preflight passed. The device integration job was skipped. |
| [NestJS and PostgreSQL CI](https://github.com/redjadet/flutter_bloc_app/actions/runs/52759942209) | The HTTP suite and the isolated PostgreSQL suite passed on `be1d54c8`. The [database suite](../../supabase/tests/online_therapy_booking.test.cjs) exercises two-client contention, request replay, cross-account denial, and cancellation under restricted roles. |
| [Real session smoke tests](../../backend/online-therapy/README.md#test-with-a-real-local-auth-session) | The isolated Supabase Auth and PostgREST stack passed booking and participant flows with real synthetic sessions. The identified outcomes include anonymous HTTP 401, outsider HTTP 404, and revocation after cancellation. |
| [Container and device rehearsal](https://github.com/redjadet/flutter_bloc_app/pull/1123) | The recorded `d3df7751` rehearsal covered a clean five-migration install, returning to the prior API image and restoring a database backup. A signed iPhone on iOS 27.3.1 used its default certificate trust over temporary HTTPS. One run verified booking, messaging, call admission, and outsider denial before the tunnel dropped. A second focused run verified draft cleanup and cancellation revocation and exited 0. |

The rehearsal used a temporary test gateway and the local Docker stack.
Persistent cloud hosting, a video provider, and healthcare compliance
assessment are outside this portfolio project's scope.
