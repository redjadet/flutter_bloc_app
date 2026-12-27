# Online Therapy connected booking

## Feature brief

The Online Therapy landing page opens a connected booking screen for the
synthetic demo. It retains the original simulated walkthrough. The connected
mode uses the app's Supabase session, a NestJS API, and PostgreSQL scheduling.

### Scope and contracts

The connected route reuses `ClientBookingCubit` with an injected availability
day. It supplies a real therapist and appointment repository. The fake
repository retains its original clock. The connected route owns its account
scope and disposes it on sign-out or account change.

The appointment port can carry the selected slot UUID. The remote repository
holds the request key through an ambiguous result and re-reads the appointment.
The server determines current role and ownership. PostgreSQL enforces a
single active booking per slot. Administrator verification and audit are
available through the API.

### Tests

- [Connected page widget test](../../apps/mobile/test/features/online_therapy_demo/connected_therapy_page_test.dart)
  covers unavailable mode, sign-in, account switching and disposal.
- [Repository tests](../../apps/mobile/test/features/online_therapy_demo/connected_therapy_test.dart)
  cover ambiguous booking retry, conflict and stale account responses.
- [HTTP tests](../../backend/online-therapy/test/therapy.test.mjs) cover
  routing, Auth and PostgREST request shape, safe failures and admin calls
  with a loopback transport fixture.
- [PostgreSQL tests](../../supabase/tests/online_therapy_booking.test.cjs)
  cover separate-session contention, replay, role gates, and audit rows.
- Real Supabase Auth and PostgREST on a disposable stack remain an integration
  test. The connected route's wiring does not provide production evidence.

### Proof commands

- In `apps/mobile`, run `flutter test --no-pub test/features/online_therapy_demo`.
- In `backend/online-therapy`, run `npm ci --ignore-scripts` and `npm test`.
- Run the [local database test](../online_therapy_demo/README.md#local-database-test).
- Run `actionlint .github/workflows/online_therapy.yml`.

### Risks and recovery

A deployed Supabase project needs its own synthetic accounts and a checked
migration order. The connected feature requires an explicit API origin. To
recover a stage before rollout, omit that origin and keep the local demo
available. Restore or re-create a dedicated test database from its known
baseline after a failed migration. Keep production recovery separate from
local fixtures.

### References

[Connected walkthrough](../online_therapy_demo/README.md#connected-booking)
and [API setup](../../backend/online-therapy/README.md).
