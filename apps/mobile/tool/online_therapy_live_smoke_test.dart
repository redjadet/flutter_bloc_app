import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_api.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_repositories.dart';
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
