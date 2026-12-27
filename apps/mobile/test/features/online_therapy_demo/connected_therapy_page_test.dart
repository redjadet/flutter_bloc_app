import 'dart:async';

import 'package:auth/auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/domain.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/repositories.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/connected_therapy_page.dart';
import 'package:flutter_bloc_app/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('unavailable, sign-in, and account switch', (tester) async {
    final auth = _FakeAuth();
    var signIns = 0;
    var disposals = 0;
    final therapists = _Therapists();
    final appointments = _Appointments(auth);

    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await auth.close();
    });

    ConnectedTherapyPage page(bool isConfigured) => ConnectedTherapyPage(
      isConfigured: isConfigured,
      authChanges: auth.authStateChanges,
      currentUser: () => auth.currentUser,
      onSignIn: () => signIns++,
      createBindings: () => (
        readRole: () => Future.value(TherapyRole.therapist),
        therapists: therapists,
        appointments: appointments,
        dispose: () => disposals++,
      ),
    );

    await tester.pumpWidget(_app(page(false)));
    await tester.pumpAndSettle();
    expect(auth.listens, 0);
    expect(auth.cancels, 0);
    expect(disposals, 0);

    await tester.pumpWidget(_app(page(true)));
    await tester.pumpAndSettle();
    expect(find.text('Sign in'), findsOneWidget);
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();
    expect(signIns, 1);
    expect(auth.listens, 1);
    expect(auth.cancels, 0);

    auth.emit(const AuthUser(id: 'acct-a', isAnonymous: false));
    await tester.pumpAndSettle();
    expect(find.text('Booked'), findsOneWidget);
    expect(therapists.listReads, 0);
    expect(auth.cancels, 0);

    auth.emit(const AuthUser(id: 'acct-b', isAnonymous: false));
    await tester.pumpAndSettle();
    expect(find.text('Booked'), findsNothing);
    expect(find.text('No appointments yet'), findsOneWidget);
    expect(disposals, 1);
    expect(therapists.listReads, 0);
    expect(auth.listens, 1);
    expect(auth.cancels, 0);

    auth.emit(null);
    await tester.pumpAndSettle();
    expect(find.text('Booked'), findsNothing);
    expect(find.text('Sign in'), findsOneWidget);
    expect(disposals, 2);
    expect(auth.listens, 1);
    expect(auth.cancels, 0);
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();
    expect(signIns, 2);
    expect(auth.cancels, 0);
    expect(tester.takeException(), isNull);
  });
}

Widget _app(Widget home) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  locale: const Locale('en'),
  home: home,
);

class _FakeAuth {
  AuthUser? current;
  int listens = 0;
  int cancels = 0;
  late final StreamController<AuthUser?> _controller =
      StreamController<AuthUser?>.broadcast(
        onListen: () => listens++,
        onCancel: () => cancels++,
      );

  AuthUser? get currentUser => current;
  Stream<AuthUser?> get authStateChanges => _controller.stream;

  void emit(AuthUser? user) {
    current = user;
    _controller.add(user);
  }

  Future<void> close() => _controller.close();
}

class _Therapists implements TherapistRepository {
  int listReads = 0;

  @override
  Future<List<TherapistProfile>> listTherapists({
    String? query,
    String? specialty,
    String? language,
  }) async {
    listReads++;
    fail('therapist list accessed while role is not client');
  }

  @override
  Future<TherapistProfile> getTherapist({required String therapistId}) async =>
      fail('unexpected getTherapist');

  @override
  Future<List<AvailabilitySlot>> listAvailability({
    required String therapistId,
    required DateTime date,
  }) async => fail('unexpected listAvailability');
}

class _Appointments implements AppointmentRepository {
  _Appointments(this.auth);
  final _FakeAuth auth;

  @override
  Future<Appointment> createAppointment({
    required String therapistId,
    required DateTime startAt,
    required DateTime endAt,
    String? slotId,
  }) async => fail('unexpected createAppointment');

  @override
  Future<List<Appointment>> listAppointmentsForCurrentRole() async {
    if (auth.current?.id != 'acct-a') return const [];
    return [
      Appointment(
        id: 'appt-a',
        therapistId: 'acct-a',
        clientId: 'client-1',
        startAt: DateTime.utc(2026, 4, 1, 9),
        endAt: DateTime.utc(2026, 4, 1, 10),
        status: AppointmentStatus.confirmed,
        createdAt: DateTime.utc(2026, 3, 1),
      ),
    ];
  }

  @override
  Future<Appointment> cancelAppointment({
    required String appointmentId,
    required String reason,
  }) async => fail('unexpected cancelAppointment');
}
