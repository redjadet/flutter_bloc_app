import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_api.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_call_api_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_messaging_api_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_repositories.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/connected_therapy_messaging_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

Future<void> verifyConnectedBooking(
  ConnectedTherapyApi api,
  DateTime day,
) async {
  expect(await api.currentRole(), TherapyRole.client);

  final therapistRepository = ConnectedTherapyTherapistRepository(api);
  final therapists = await therapistRepository.listTherapists();
  expect(therapists, isNotEmpty);

  final therapistId = therapists.first.id;
  final slots = await therapistRepository.listAvailability(
    therapistId: therapistId,
    date: day,
  );
  expect(slots, isNotEmpty);
  final slot = slots.first;

  final appointmentRepository = ConnectedTherapyAppointmentRepository(
    api,
    const Uuid().v4,
  );
  final created = await appointmentRepository.createAppointment(
    therapistId: slot.therapistId,
    startAt: slot.startAt,
    endAt: slot.endAt,
    slotId: slot.id,
  );
  expect(created.status, AppointmentStatus.confirmed);

  final appointments = await appointmentRepository
      .listAppointmentsForCurrentRole();
  expect(
    appointments.any((appointment) => appointment.id == created.id),
    isTrue,
  );

  final cancelled = await appointmentRepository.cancelAppointment(
    appointmentId: created.id,
    reason: 'Synthetic test',
  );
  expect(cancelled.status, AppointmentStatus.cancelled);

  final reopened = await therapistRepository.listAvailability(
    therapistId: therapistId,
    date: day,
  );
  expect(reopened.any((candidate) => candidate.id == slot.id), isTrue);
}

void main() {
  test('local Supabase session books and cancels through NestJS', () async {
    final supabaseOrigin = _loopbackOrigin('THERAPY_LIVE_SUPABASE_ORIGIN');
    final apiOrigin = _loopbackOrigin('THERAPY_LIVE_API_ORIGIN');
    final email = _requiredSetting('THERAPY_LIVE_EMAIL');
    expect(
      email.endsWith('@example.test'),
      isTrue,
      reason: 'Synthetic email required',
    );

    final clockDay = DateTime.tryParse(
      '${_requiredSetting('THERAPY_LIVE_DAY')}T00:00:00Z',
    );
    if (clockDay == null) fail('Expected a seeded UTC date');

    final supabase = SupabaseClient(
      supabaseOrigin.toString(),
      _requiredSetting('THERAPY_LIVE_PUBLISHABLE_KEY'),
    );
    final dio = Dio();
    addTearDown(() async {
      dio.close(force: true);
      await supabase.dispose();
    });

    try {
      await supabase.auth.signInWithPassword(
        email: email,
        password: _requiredSetting('THERAPY_LIVE_PASSWORD'),
      );
    } on AuthException {
      fail('Synthetic local Supabase sign-in failed');
    }

    final api = ConnectedTherapyApi(
      dio: dio,
      origin: apiOrigin,
      readSession: () {
        final session = supabase.auth.currentSession;
        if (session == null) return null;
        return (userId: session.user.id, accessToken: session.accessToken);
      },
    );
    await verifyConnectedBooking(api, clockDay);
  });

  test('local Supabase participants exchange appointment messages', () async {
    final client = await _messagingActor('');
    final therapist = await _messagingActor('THERAPIST_');
    final outsider = await _messagingActor('OUTSIDER_');
    expect(await client.currentRole(), TherapyRole.client);
    expect(await therapist.currentRole(), TherapyRole.therapist);
    expect(await outsider.currentRole(), TherapyRole.client);
    expect({client.userId, therapist.userId, outsider.userId}, hasLength(3));

    final day = DateTime.parse(
      '${_requiredSetting('THERAPY_LIVE_DAY')}T00:00:00Z',
    );
    final directory = ConnectedTherapyTherapistRepository(client);
    final assignedTherapist = (await directory.listTherapists()).singleWhere(
      (profile) => profile.userId == therapist.userId,
      orElse: () =>
          fail('The signed-in therapist must be in the local directory'),
    );
    final available = await directory.listAvailability(
      therapistId: assignedTherapist.id,
      date: day,
    );
    final slot = available.first;
    const uuid = Uuid();
    final appointments = ConnectedTherapyAppointmentRepository(client, uuid.v4);
    Future<Appointment> book() => appointments.createAppointment(
      therapistId: slot.therapistId,
      startAt: slot.startAt,
      endAt: slot.endAt,
      slotId: slot.id,
    );
    final active = await book();
    final clientMessages = ConnectedTherapyMessagingApiRepository(client);
    final therapistMessages = ConnectedTherapyMessagingApiRepository(therapist);
    final outsiderMessages = ConnectedTherapyMessagingApiRepository(outsider);
    final clientCalls = ConnectedTherapyCallApiRepository(client);
    final therapistCalls = ConnectedTherapyCallApiRepository(therapist);
    final outsiderCalls = ConnectedTherapyCallApiRepository(outsider);
    late CallSession clientCall;
    late CallSession therapistCall;
    final key = uuid.v4();
    const body = 'Synthetic client message';
    final denied = throwsA(
      isA<ConnectedTherapyMessagingFailure>().having(
        (error) => error.kind,
        'kind',
        ConnectedTherapyMessagingFailureKind.inaccessible,
      ),
    );
    try {
      clientCall = await clientCalls.createSession(appointmentId: active.id);
      therapistCall = await therapistCalls.createSession(
        appointmentId: active.id,
      );
      expect(
        (await clientCalls.join(callSessionId: clientCall.id)).joinStatus,
        CallJoinStatus.connected,
      );
      expect(
        (await therapistCalls.join(callSessionId: therapistCall.id)).joinStatus,
        CallJoinStatus.connected,
      );
      await expectLater(
        outsiderCalls.createSession(appointmentId: active.id),
        throwsA(
          isA<ConnectedTherapyFailure>().having(
            (error) => error.status,
            'status',
            404,
          ),
        ),
      );
      expect(await clientMessages.listMessages(active.id), isEmpty);
      final first = await clientMessages.sendMessage(
        active.id,
        ' $body\n',
        requestId: key,
      );
      expect(
        await clientMessages.sendMessage(active.id, body, requestId: key),
        first,
      );
      await expectLater(
        client.post('/appointments/${active.id}/messages', {
          'body': 'Different text',
        }, requestId: key),
        throwsA(
          isA<ConnectedTherapyFailure>().having(
            (error) => error.status,
            'status',
            409,
          ),
        ),
      );
      final received = (await therapistMessages.listMessages(active.id)).single;
      expect(received.id, first);
      expect(received.senderId, client.userId);
      expect(received.body, body);
      final reply = await therapistMessages.sendMessage(
        active.id,
        'Synthetic therapist reply',
        requestId: uuid.v4(),
      );
      final thread = await clientMessages.listMessages(active.id);
      expect(thread.map((message) => message.id), [reply, first]);
      expect(thread.first.senderId, therapist.userId);
      await expectLater(outsiderMessages.listMessages(active.id), denied);
      await expectLater(
        outsiderMessages.sendMessage(active.id, body, requestId: uuid.v4()),
        denied,
      );
    } finally {
      await appointments.cancelAppointment(
        appointmentId: active.id,
        reason: 'Synthetic messaging test',
      );
    }
    for (final participant in [clientMessages, therapistMessages]) {
      await expectLater(participant.listMessages(active.id), denied);
      await expectLater(
        participant.sendMessage(active.id, body, requestId: uuid.v4()),
        denied,
      );
    }
    await expectLater(
      clientCalls.join(callSessionId: clientCall.id),
      throwsA(isA<ConnectedTherapyFailure>()),
    );
    await expectLater(
      therapistCalls.join(callSessionId: therapistCall.id),
      throwsA(isA<ConnectedTherapyFailure>()),
    );
    await expectLater(
      clientCalls.createSession(appointmentId: active.id),
      throwsA(isA<ConnectedTherapyFailure>()),
    );
    await expectLater(
      clientMessages.sendMessage(active.id, body, requestId: key),
      denied,
    );
    final rebooked = await book();
    try {
      expect(rebooked.id, isNot(active.id));
      expect(await clientMessages.listMessages(rebooked.id), isEmpty);
      final rebookedCall = await clientCalls.createSession(
        appointmentId: rebooked.id,
      );
      expect(rebookedCall.id, isNot(clientCall.id));
      expect(
        (await clientCalls.join(callSessionId: rebookedCall.id)).joinStatus,
        CallJoinStatus.connected,
      );
    } finally {
      await appointments.cancelAppointment(
        appointmentId: rebooked.id,
        reason: 'Synthetic messaging test cleanup',
      );
    }
  });
}

Future<ConnectedTherapyApi> _messagingActor(String prefix) async {
  final email = _requiredSetting('THERAPY_LIVE_${prefix}EMAIL');
  expect(
    email.endsWith('@example.test'),
    isTrue,
    reason: 'Synthetic email required',
  );
  final supabase = SupabaseClient(
    _loopbackOrigin('THERAPY_LIVE_SUPABASE_ORIGIN').toString(),
    _requiredSetting('THERAPY_LIVE_PUBLISHABLE_KEY'),
  );
  final dio = Dio();
  addTearDown(() async {
    dio.close(force: true);
    await supabase.dispose();
  });
  try {
    await supabase.auth.signInWithPassword(
      email: email,
      password: _requiredSetting('THERAPY_LIVE_${prefix}PASSWORD'),
    );
  } on AuthException {
    fail('Synthetic local Supabase sign-in failed');
  }
  return ConnectedTherapyApi(
    dio: dio,
    origin: _loopbackOrigin('THERAPY_LIVE_API_ORIGIN'),
    readSession: () {
      final session = supabase.auth.currentSession;
      if (session == null) return null;
      return (userId: session.user.id, accessToken: session.accessToken);
    },
  );
}

String _requiredSetting(String name) {
  final value = Platform.environment[name];
  if (value == null || value.isEmpty) fail('Missing local test setting: $name');
  return value;
}

Uri _loopbackOrigin(String name) {
  final uri = Uri.tryParse(_requiredSetting(name));
  if (uri == null ||
      !const {'http', 'https'}.contains(uri.scheme) ||
      !const {'127.0.0.1', '::1', 'localhost'}.contains(uri.host) ||
      !uri.hasPort ||
      uri.port < 1 ||
      uri.port > 65535 ||
      uri.userInfo.isNotEmpty ||
      uri.hasFragment ||
      uri.hasQuery ||
      (uri.path.isNotEmpty && uri.path != '/')) {
    fail('$name must be a loopback origin with an explicit port');
  }
  return uri;
}
