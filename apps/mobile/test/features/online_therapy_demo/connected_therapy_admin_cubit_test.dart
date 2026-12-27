import 'dart:async';

import 'package:flutter_bloc_app/features/online_therapy_demo/domain/connected_therapy_admin_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/cubit/connected_therapy_admin_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late _Repo repo;
  ConnectedTherapyAdminCubit? cubit;

  ConnectedTherapyAdminCubit open() => cubit = ConnectedTherapyAdminCubit(repo);

  setUp(() {
    repo = _Repo();
    cubit = null;
  });

  tearDown(() async {
    final current = cubit;
    cubit = null;
    await current?.close();
  });

  test('successful mutation refreshes returned server state', () async {
    final c = open();
    await c.refresh();
    await c.setVerification(therapistId: 'a', verified: true);
    expect(repo.loads, 2);
    expect(c.state.snapshot!.candidates.single.title, 'server');
    expect(c.state.snapshot!.candidates.single.verified, isTrue);
    expect(c.state.busy, isFalse);
    expect(c.state.error, isNull);
  });

  test(
    'repeated and conflicting toggles ignored while mutation in flight',
    () async {
      final c = open();
      await c.refresh();
      repo.gate = Completer<void>();
      final first = c.setVerification(therapistId: 'a', verified: true);
      await pumpEventQueue();
      await c.setVerification(therapistId: 'a', verified: true);
      await c.setVerification(therapistId: 'a', verified: false);
      expect(repo.writes, [('a', true)]);
      repo.gate!.complete();
      await first;
      expect(c.state.snapshot!.candidates.single.verified, isTrue);
    },
  );

  test('no-op and unknown candidate ignored', () async {
    final c = open();
    await c.refresh();
    await c.setVerification(therapistId: 'a', verified: false);
    await c.setVerification(therapistId: 'missing', verified: true);
    expect(repo.writes, isEmpty);
    expect(repo.loads, 1);
  });

  test(
    'forbidden read or write clears snapshot until refresh succeeds',
    () async {
      final c = open();
      repo.loadFailure = const ConnectedTherapyAdminFailure(accessDenied: true);
      await c.refresh();
      expect(c.state.snapshot, isNull);
      expect(c.state.error, ConnectedTherapyAdminError.accessDenied);
      await c.setVerification(therapistId: 'a', verified: true);
      expect(repo.writes, isEmpty);

      repo.loadFailure = null;
      await c.refresh();
      expect(c.state.snapshot, isNotNull);
      expect(c.state.error, isNull);

      repo.writeFailure = const ConnectedTherapyAdminFailure(
        accessDenied: true,
      );
      await c.setVerification(therapistId: 'a', verified: true);
      expect(c.state.snapshot, isNull);
      expect(c.state.error, ConnectedTherapyAdminError.accessDenied);
      final writes = repo.writes.length;
      await c.setVerification(therapistId: 'a', verified: false);
      expect(repo.writes.length, writes);

      repo.writeFailure = null;
      await c.refresh();
      await c.setVerification(therapistId: 'a', verified: true);
      expect(c.state.snapshot!.candidates.single.verified, isTrue);
    },
  );

  test('generic unavailable fails without optimistic success', () async {
    final c = open();
    await c.refresh();
    repo.writeFailure = const ConnectedTherapyAdminFailure(accessDenied: false);
    await c.setVerification(therapistId: 'a', verified: true);
    expect(c.state.error, ConnectedTherapyAdminError.unavailable);
    expect(c.state.snapshot?.candidates.single.verified, isNot(isTrue));
    expect(c.state.busy, isFalse);
  });

  test('close during in-flight write prevents subsequent reload', () async {
    final c = open();
    await c.refresh();
    repo.gate = Completer<void>();
    final pending = c.setVerification(therapistId: 'a', verified: true);
    await pumpEventQueue();
    final loads = repo.loads;
    await c.close();
    cubit = null;
    repo.gate!.complete();
    await pending;
    await pumpEventQueue();
    expect(repo.loads, loads);
  });
}

class _Repo implements ConnectedTherapyAdminRepository {
  ConnectedTherapyAdminSnapshot snapshot = const ConnectedTherapyAdminSnapshot(
    candidates: [
      TherapyVerificationCandidate(id: 'a', title: 'local', verified: false),
    ],
    events: [],
  );
  ConnectedTherapyAdminFailure? loadFailure;
  ConnectedTherapyAdminFailure? writeFailure;
  Completer<void>? gate;
  int loads = 0;
  final writes = <(String, bool)>[];

  @override
  Future<ConnectedTherapyAdminSnapshot> load() async {
    loads++;
    final failure = loadFailure;
    if (failure != null) throw failure;
    return snapshot;
  }

  @override
  Future<void> setVerification({
    required String therapistId,
    required bool verified,
  }) async {
    writes.add((therapistId, verified));
    final pending = gate;
    if (pending != null) await pending.future;
    final failure = writeFailure;
    if (failure != null) throw failure;
    snapshot = ConnectedTherapyAdminSnapshot(
      candidates: [
        TherapyVerificationCandidate(
          id: therapistId,
          title: 'server',
          verified: verified,
        ),
      ],
      events: const [],
    );
  }
}
