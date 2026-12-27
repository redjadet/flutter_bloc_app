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

class _Messaging implements ConnectedTherapyMessagingRepository {
  _Messaging(this.auth);
  final _FakeAuth auth;
  int listCalls = 0;
  bool denied = false;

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
    ];
  }

  @override
  Future<String> sendMessage(
    String appointmentId,
    String body, {
    required String requestId,
  }) async => fail('unexpected sendMessage');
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
