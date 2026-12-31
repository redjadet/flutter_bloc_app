import 'dart:async';

import 'package:auth/auth.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/connected_therapy_admin_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/connected_therapy_messaging_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/domain.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/repositories.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/connected_therapy_page.dart';
import 'package:flutter_bloc_app/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('connected call is simulated and clears on account switch', (
    tester,
  ) async {
    final auth = _FakeAuth();
    final calls = _Calls();
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await auth.close();
    });
    await tester.pumpWidget(
      _app(
        ConnectedTherapyPage(
          isConfigured: true,
          authChanges: auth.authStateChanges,
          currentUser: () => auth.currentUser,
          onSignIn: () {},
          createBindings: () => (
            readRole: () => Future.value(TherapyRole.therapist),
            therapists: _Therapists(),
            appointments: _Appointments(auth),
            admin: _AdminFixture(),
            messaging: _Messaging(auth),
            calls: calls,
            dispose: () {},
          ),
        ),
      ),
    );
    auth.emit(const AuthUser(id: 'acct-a', isAnonymous: false));
    await tester.pumpAndSettle();
    final l10n = lookupAppLocalizations(const Locale('en'));
    await tester.tap(find.byTooltip(l10n.onlineTherapyDemoNavCall));
    await tester.pumpAndSettle();
    expect(find.text(l10n.productionReadinessModeSimulated), findsOneWidget);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 620);
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    tester.view.resetDevicePixelRatio();
    tester.view.resetPhysicalSize();
    tester.platformDispatcher.clearTextScaleFactorTestValue();
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.createSessionButtonLabel));
    await tester.pumpAndSettle();
    expect(find.text('Session: grant'), findsNothing);
    expect(find.text('Join status: preparing'), findsOneWidget);
    await tester.tap(find.byType(CheckboxListTile).at(0));
    await tester.tap(find.byType(CheckboxListTile).at(1));
    await tester.tap(find.text(l10n.joinButtonLabel));
    await tester.pumpAndSettle();
    expect(find.text('Join status: connected'), findsOneWidget);
    calls.denied = true;
    await tester.tap(find.text(l10n.joinButtonLabel));
    await tester.pumpAndSettle();
    expect(find.text('Join status: -'), findsOneWidget);
    await tester.tap(find.text(l10n.createSessionButtonLabel));
    await tester.pumpAndSettle();
    auth.emit(const AuthUser(id: 'acct-b', isAnonymous: false));
    await tester.pumpAndSettle();
    expect(find.text('Join status: preparing'), findsNothing);
    expect(find.text('No appointments yet'), findsOneWidget);
  });

  testWidgets('unavailable, sign-in, and account switch', (tester) async {
    final auth = _FakeAuth();
    var signIns = 0;
    var disposals = 0;
    final therapists = _Therapists();
    final appointments = _Appointments(auth);
    final admin = _AdminFixture();
    final messaging = _Messaging(auth);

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
        admin: admin,
        messaging: messaging,
        calls: _Calls(),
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
    expect(admin.loads, 0);
    expect(find.text('Therapist verification'), findsNothing);
    expect(find.text('Audit feed'), findsNothing);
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

  testWidgets('admin verification and account switch', (tester) async {
    final auth = _FakeAuth();
    final therapists = _Therapists();
    final appointments = _Appointments(auth);
    final adminA = _AdminFixture();
    final adminB = _AdminFixture();
    final messaging = _Messaging(auth);

    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await auth.close();
    });

    await tester.pumpWidget(
      _app(
        ConnectedTherapyPage(
          isConfigured: true,
          authChanges: auth.authStateChanges,
          currentUser: () => auth.currentUser,
          onSignIn: () {},
          createBindings: () {
            final userId = auth.currentUser?.id;
            return (
              readRole: () => Future.value(
                userId == 'acct-a' ? TherapyRole.admin : TherapyRole.therapist,
              ),
              therapists: therapists,
              appointments: appointments,
              admin: userId == 'acct-b' ? adminB : adminA,
              messaging: messaging,
              calls: _Calls(),
              dispose: () {},
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    auth.emit(const AuthUser(id: 'acct-a', isAnonymous: false));
    await tester.pumpAndSettle();
    expect(find.text('Appointments'), findsWidgets);
    expect(find.text('Therapist verification'), findsOneWidget);
    expect(find.text('Audit feed'), findsOneWidget);
    expect(find.text('Booked'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
    expect(
      find.byTooltip(
        lookupAppLocalizations(const Locale('en'))
            .onlineTherapyConnectedMessages,
      ),
      findsNothing,
    );

    await tester.tap(find.text('Therapist verification'));
    await tester.pumpAndSettle();
    expect(find.text('Demo therapist'), findsOneWidget);
    expect(find.text('Unverified'), findsOneWidget);

    await tester.tap(find.text('Verify'));
    await tester.pumpAndSettle();
    expect(adminA.verified, isTrue);
    expect(find.text('Revoke verification'), findsOneWidget);

    await tester.tap(find.text('Audit feed'));
    await tester.pumpAndSettle();
    expect(find.text('Therapist verification changed'), findsOneWidget);

    await tester.tap(find.text('Therapist verification'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Revoke verification'));
    await tester.pumpAndSettle();
    expect(adminA.verified, isFalse);
    expect(find.text('Unverified'), findsOneWidget);

    adminA.denied = true;
    await tester.tap(find.text('Verify'));
    await tester.pumpAndSettle();
    expect(find.text('Administrator access is required'), findsOneWidget);
    expect(find.text('Therapist verification'), findsNothing);
    expect(find.text('Audit feed'), findsNothing);
    expect(find.text('Booked'), findsNothing);

    auth.emit(const AuthUser(id: 'acct-b', isAnonymous: false));
    await tester.pumpAndSettle();
    expect(find.text('Demo therapist'), findsNothing);
    expect(find.text('Therapist verification changed'), findsNothing);
    expect(find.text('Therapist verification'), findsNothing);
    expect(find.text('Audit feed'), findsNothing);
    expect(adminB.loads, 0);
    expect(tester.takeException(), isNull);
  });

  testWidgets('opens appointment thread and drops it on account swap', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 620);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    final auth = _FakeAuth();
    final therapists = _Therapists();
    final appointments = _Appointments(auth);
    final admin = _AdminFixture();
    final messaging = _Messaging(auth);

    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await auth.close();
    });

    await tester.pumpWidget(
      _app(
        ConnectedTherapyPage(
          isConfigured: true,
          authChanges: auth.authStateChanges,
          currentUser: () => auth.currentUser,
          onSignIn: () {},
          createBindings: () => (
            readRole: () => Future.value(TherapyRole.therapist),
            therapists: therapists,
            appointments: appointments,
            admin: admin,
            messaging: messaging,
            calls: _Calls(),
            dispose: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    auth.emit(const AuthUser(id: 'acct-a', isAnonymous: false));
    await tester.pumpAndSettle();
    final messagesLabel = lookupAppLocalizations(const Locale('en'))
        .onlineTherapyConnectedMessages;
    tester.view.physicalSize = const Size(320, 620);
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpAndSettle();
    expect(find.text('Cancel').hitTestable(), findsOneWidget);
    expect(find.byTooltip(messagesLabel).hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
    tester.platformDispatcher.clearTextScaleFactorTestValue();
    tester.view.physicalSize = const Size(360, 620);
    await tester.pumpAndSettle();
    expect(find.byTooltip(messagesLabel), findsOneWidget);

    await tester.tap(find.byTooltip(messagesLabel));
    await tester.pumpAndSettle();
    expect(find.text('Hello from acct-a'), findsOneWidget);
    expect(messaging.listCalls, 1);

    final composer = find.byType(TextField);
    await tester.enterText(composer, 'Private draft');
    tester.view.viewInsets = const FakeViewPadding(bottom: 260);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    tester.view.resetViewInsets();
    await tester.pumpAndSettle();

    messaging.denied = true;
    await tester.tap(find.byTooltip('Refresh'));
    await tester.pumpAndSettle();
    expect(
      find.text('Messages for this appointment are unavailable.'),
      findsOneWidget,
    );
    expect(find.text('Private draft'), findsNothing);
    expect(find.text('Hello from acct-a'), findsNothing);
    expect(composer, findsNothing);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Hello from acct-a'), findsNothing);
    expect(find.text('Booked'), findsOneWidget);

    messaging.denied = false;
    await tester.tap(find.byTooltip(messagesLabel));
    await tester.pumpAndSettle();
    expect(find.text('Hello from acct-a'), findsOneWidget);
    await tester.enterText(composer, 'Another draft');

    auth.emit(const AuthUser(id: 'acct-b', isAnonymous: false));
    await tester.pumpAndSettle();
    expect(find.text('Hello from acct-a'), findsNothing);
    expect(find.text('Another draft'), findsNothing);
    expect(find.byTooltip(messagesLabel), findsNothing);
    expect(find.text('No appointments yet'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('client retries role lookup, books and cancels an appointment', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(400, 800);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    final l10n = lookupAppLocalizations(const Locale('en'));
    final now = DateTime.now();
    final utcDay = DateTime.utc(now.year, now.month, now.day);
    final slotStart = utcDay.add(const Duration(hours: 10));
    final therapist = TherapistProfile(
      id: 'therapist-client',
      userId: 'therapist-user',
      title: 'Client therapist',
      specialties: const ['CBT'],
      languages: const ['en'],
      bio: 'Client fixture bio',
      rating: 4.8,
      isVerified: true,
    );
    final slot = AvailabilitySlot(
      id: 'slot-today',
      therapistId: therapist.id,
      startAt: slotStart,
      endAt: slotStart.add(const Duration(hours: 1)),
      status: AvailabilitySlotStatus.available,
    );

    final auth = _FakeAuth();
    final therapists = _ClientTherapists(therapist, slot);
    final appointments = _ClientAppointments();
    final admin = _AdminFixture();
    final messaging = _Messaging(auth);
    var roleFails = true;
    var bindings = 0;
    var disposals = 0;

    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await auth.close();
    });

    await tester.pumpWidget(
      _app(
        ConnectedTherapyPage(
          isConfigured: true,
          authChanges: auth.authStateChanges,
          currentUser: () => auth.currentUser,
          onSignIn: () {},
          createBindings: () {
            bindings++;
            return (
              readRole: () async {
                if (roleFails) {
                  throw StateError('role unavailable');
                }
                return TherapyRole.client;
              },
              therapists: therapists,
              appointments: appointments,
              admin: admin,
              messaging: messaging,
              calls: _Calls(),
              dispose: () => disposals++,
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    auth.emit(const AuthUser(id: 'acct-a', isAnonymous: false));
    await tester.pumpAndSettle();
    expect(find.text(l10n.onlineTherapyConnectedLoadFailed), findsOneWidget);
    expect(find.text(l10n.retryButtonShortLabel), findsOneWidget);
    expect(bindings, 1);
    expect(disposals, 1);
    expect(therapists.listReads, 0);

    roleFails = false;
    await tester.tap(find.text(l10n.retryButtonShortLabel));
    await tester.pumpAndSettle();
    expect(bindings, 2);
    expect(find.text(therapist.title), findsOneWidget);
    expect(find.text(l10n.bookButtonLabel), findsOneWidget);
    expect(therapists.availabilityDates.last, utcDay);
    expect(find.text(l10n.bookedLabel), findsNothing);
    expect(find.text(l10n.cancelledLabel), findsNothing);

    final availabilityBeforeBook = therapists.availabilityReads;
    final appointmentReadsBeforeBook = appointments.listReads;
    await tester.tap(find.text(l10n.bookButtonLabel));
    await tester.pumpAndSettle();
    expect(appointments.createdSlotIds, ['slot-today']);
    expect(therapists.availabilityReads, greaterThan(availabilityBeforeBook));
    expect(appointments.listReads, greaterThan(appointmentReadsBeforeBook));
    expect(find.text(l10n.bookedLabel), findsOneWidget);
    expect(find.text(l10n.cancelButtonLabel), findsOneWidget);
    expect(find.byTooltip(l10n.onlineTherapyConnectedMessages), findsOneWidget);

    await tester.tap(find.text(l10n.cancelButtonLabel));
    await tester.pumpAndSettle();
    expect(appointments.cancelledIds, ['appt-client']);
    expect(find.text(l10n.cancelledLabel), findsOneWidget);
    expect(find.text(l10n.bookedLabel), findsNothing);
    expect(find.text(l10n.cancelButtonLabel), findsNothing);
    expect(find.byTooltip(l10n.onlineTherapyConnectedMessages), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('ambiguous send retries the same key and discard skips resend', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 620);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    final l10n = lookupAppLocalizations(const Locale('en'));
    final auth = _FakeAuth();
    final therapists = _Therapists();
    final appointments = _Appointments(auth);
    final admin = _AdminFixture();
    final messaging = _Messaging(auth)
      ..handleSends = true
      ..sendFailuresRemaining = 1;

    addTearDown(() async {
      await tester.pumpWidget(const SizedBox.shrink());
      await auth.close();
    });

    await tester.pumpWidget(
      _app(
        ConnectedTherapyPage(
          isConfigured: true,
          authChanges: auth.authStateChanges,
          currentUser: () => auth.currentUser,
          onSignIn: () {},
          createBindings: () => (
            readRole: () => Future.value(TherapyRole.therapist),
            therapists: therapists,
            appointments: appointments,
            admin: admin,
            messaging: messaging,
            calls: _Calls(),
            dispose: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    auth.emit(const AuthUser(id: 'acct-a', isAnonymous: false));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(l10n.onlineTherapyConnectedMessages));
    await tester.pumpAndSettle();
    expect(find.text('Hello from acct-a'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Need a quieter slot');
    await tester.tap(find.text(l10n.sendButtonLabel));
    await tester.pumpAndSettle();
    expect(messaging.sent, hasLength(1));
    expect(messaging.sent.single.body, 'Need a quieter slot');
    expect(
      find.text(l10n.onlineTherapyConnectedMessageSendFailed),
      findsOneWidget,
    );
    expect(find.text(l10n.retryButtonShortLabel), findsOneWidget);
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller?.text,
      'Need a quieter slot',
    );

    await tester.tap(find.text(l10n.retryButtonShortLabel));
    await tester.pumpAndSettle();
    expect(messaging.sent, hasLength(2));
    expect(messaging.sent[1].requestId, messaging.sent[0].requestId);
    expect(messaging.sent[1].body, 'Need a quieter slot');
    expect(find.text('Need a quieter slot'), findsOneWidget);
    expect(find.text('Hello from acct-a'), findsOneWidget);
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller?.text,
      isEmpty,
    );
    expect(find.text(l10n.retryButtonShortLabel), findsNothing);

    messaging.sendFailuresRemaining = 1;
    await tester.enterText(find.byType(TextField), 'Discard this draft');
    await tester.tap(find.text(l10n.sendButtonLabel));
    await tester.pumpAndSettle();
    expect(messaging.sent, hasLength(3));
    expect(
      find.text(l10n.onlineTherapyConnectedMessageDiscard),
      findsOneWidget,
    );

    await tester.tap(find.text(l10n.onlineTherapyConnectedMessageDiscard));
    await tester.pumpAndSettle();
    expect(messaging.sent, hasLength(3));
    expect(find.text('Discard this draft'), findsNothing);
    expect(find.text(l10n.retryButtonShortLabel), findsNothing);
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller?.text,
      isEmpty,
    );
    expect(find.text('Need a quieter slot'), findsOneWidget);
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

class _ClientTherapists implements TherapistRepository {
  new(this.therapist, this.slot);
  final TherapistProfile therapist;
  final AvailabilitySlot slot;
  int listReads = 0;
  int availabilityReads = 0;
  final availabilityDates = <DateTime>[];

  @override
  Future<List<TherapistProfile>> listTherapists({
    String? query,
    String? specialty,
    String? language,
  }) async {
    listReads++;
    return [therapist];
  }

  @override
  Future<TherapistProfile> getTherapist({required String therapistId}) async =>
      therapistId == therapist.id
      ? therapist
      : fail('unexpected getTherapist $therapistId');

  @override
  Future<List<AvailabilitySlot>> listAvailability({
    required String therapistId,
    required DateTime date,
  }) async {
    availabilityReads++;
    availabilityDates.add(date);
    if (therapistId != therapist.id) {
      fail('unexpected listAvailability $therapistId');
    }
    final utc = date.toUtc();
    final startAt = DateTime.utc(utc.year, utc.month, utc.day, 10);
    return [
      AvailabilitySlot(
        id: slot.id,
        therapistId: therapist.id,
        startAt: startAt,
        endAt: startAt.add(const Duration(hours: 1)),
        status: AvailabilitySlotStatus.available,
      ),
    ];
  }
}

class _ClientAppointments implements AppointmentRepository {
  int listReads = 0;
  final createdSlotIds = <String>[];
  final cancelledIds = <String>[];
  final rows = <Appointment>[];

  @override
  Future<Appointment> createAppointment({
    required String therapistId,
    required DateTime startAt,
    required DateTime endAt,
    String? slotId,
  }) async {
    if (slotId == null || slotId.isEmpty) {
      fail('missing slot id');
    }
    createdSlotIds.add(slotId);
    final appointment = Appointment(
      id: 'appt-client',
      therapistId: therapistId,
      clientId: 'acct-a',
      startAt: startAt,
      endAt: endAt,
      status: AppointmentStatus.confirmed,
      createdAt: DateTime.utc(2026, 12, 27),
    );
    rows
      ..removeWhere((item) => item.id == appointment.id)
      ..add(appointment);
    return appointment;
  }

  @override
  Future<List<Appointment>> listAppointmentsForCurrentRole() async {
    listReads++;
    return List<Appointment>.unmodifiable(rows);
  }

  @override
  Future<Appointment> cancelAppointment({
    required String appointmentId,
    required String reason,
  }) async {
    cancelledIds.add(appointmentId);
    final index = rows.indexWhere((item) => item.id == appointmentId);
    if (index < 0) fail('unknown appointment $appointmentId');
    final current = rows[index];
    final cancelled = Appointment(
      id: current.id,
      therapistId: current.therapistId,
      clientId: current.clientId,
      startAt: current.startAt,
      endAt: current.endAt,
      status: AppointmentStatus.cancelled,
      createdAt: current.createdAt,
      cancelReason: reason,
    );
    rows[index] = cancelled;
    return cancelled;
  }
}

class _Messaging implements ConnectedTherapyMessagingRepository {
  _Messaging(this.auth);
  final _FakeAuth auth;
  int listCalls = 0;
  bool denied = false;
  bool handleSends = false;
  int sendFailuresRemaining = 0;
  final sent = <({String body, String requestId})>[];
  final extra = <Message>[];

  @override
  Future<List<Message>> listMessages(String appointmentId) async {
    listCalls++;
    if (denied || auth.current?.id != 'acct-a') {
      throw const ConnectedTherapyMessagingFailure(
        ConnectedTherapyMessagingFailureKind.inaccessible,
      );
    }
    return [
      Message(
        id: 'msg-a',
        conversationId: appointmentId,
        senderId: 'acct-a',
        body: 'Hello from acct-a',
        sentAt: DateTime.utc(2026, 4, 1, 9),
        deliveryStatus: MessageDeliveryStatus.sent,
        retryCount: 0,
      ),
      ...extra,
    ];
  }

  @override
  Future<String> sendMessage(
    String appointmentId,
    String body, {
    required String requestId,
  }) async {
    if (!handleSends) fail('unexpected sendMessage');
    sent.add((body: body, requestId: requestId));
    if (sendFailuresRemaining > 0) {
      sendFailuresRemaining--;
      throw const ConnectedTherapyMessagingFailure(
        ConnectedTherapyMessagingFailureKind.unavailable,
      );
    }
    final id = 'msg-sent-${extra.length + 1}';
    extra.add(
      Message(
        id: id,
        conversationId: appointmentId,
        senderId: auth.current?.id ?? 'acct-a',
        body: body,
        sentAt: DateTime.utc(2026, 4, 1, 10),
        deliveryStatus: MessageDeliveryStatus.sent,
        retryCount: 0,
      ),
    );
    return id;
  }
}

class _AdminFixture implements ConnectedTherapyAdminRepository {
  static const therapistId = '11111111-1111-4111-8111-111111111111';

  int loads = 0;
  bool verified = false;
  bool changed = false;
  bool denied = false;

  @override
  Future<ConnectedTherapyAdminSnapshot> load() async {
    loads++;
    return ConnectedTherapyAdminSnapshot(
      candidates: [
        TherapyVerificationCandidate(
          id: therapistId,
          title: 'Demo therapist',
          verified: verified,
        ),
      ],
      events: changed
          ? [
              TherapyAdminAuditEvent(
                id: '1',
                occurredAt: DateTime.utc(2026, 1, 2, 3, 4, 5),
                kind: TherapyAdminAuditKind.therapistVerificationChanged,
                therapistId: therapistId,
                verified: verified,
              ),
            ]
          : const [],
    );
  }

  @override
  Future<void> setVerification({
    required String therapistId,
    required bool verified,
  }) async {
    if (denied) throw const ConnectedTherapyAdminFailure(accessDenied: true);
    if (therapistId != _AdminFixture.therapistId) {
      throw StateError('unknown therapist');
    }
    this.verified = verified;
    changed = true;
  }
}

class _Calls implements TherapyCallRepository {
  bool denied = false;
  @override
  Future<CallSession> createSession({required String appointmentId}) async =>
      CallSession(
        id: 'grant',
        appointmentId: appointmentId,
        roomId: '',
        provider: CallProvider.simulated,
        joinStatus: CallJoinStatus.preparing,
      );

  @override
  Future<CallSession> join({required String callSessionId}) async {
    if (denied) throw StateError('access denied');
    return CallSession(
      id: callSessionId,
      appointmentId: 'appt-a',
      roomId: '',
      provider: CallProvider.simulated,
      joinStatus: CallJoinStatus.connected,
    );
  }
}
