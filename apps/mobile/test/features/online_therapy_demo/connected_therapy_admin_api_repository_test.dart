import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_admin_api_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_api.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/connected_therapy_admin_repository.dart';
import 'package:flutter_test/flutter_test.dart';

const _therapistId = '3f1c2a90-6b4e-4d21-9c7a-1e8f0b5d4a62';
const _otherTherapistId = '7c2e1d44-0a8b-4f63-91d2-6b5a8c3e7f10';

class _ReplyFixture {
  _ReplyFixture({required this.respond});

  String userId = 'admin-a';
  final calls = <({String method, String path, Object? body})>[];
  final (int, Object?) Function(String path) respond;
}

void _registerAdminRepositoryTests(
  ConnectedTherapyAdminApiRepository Function(_ReplyFixture) create,
) {
  Object candidates({bool verified = true}) => [
    {'id': _therapistId, 'title': 'Dr. Lin', 'verified': verified},
    {'id': _otherTherapistId, 'title': 'Dr. Omar', 'verified': false},
  ];

  Object audit() => [
    {
      'id': 9,
      'occurred_at': '2026-04-02T08:15:30.000Z',
      'event_kind': 'therapist_verification_changed',
      'therapist_id': _therapistId,
      'verified': false,
      'actor_id': 'a1b2c3d4-e5f6-4789-8abc-def012345678',
      'appointment_id': null,
    },
    {
      'id': 4,
      'occurred_at': '2026-04-01T18:00:00.000Z',
      'event_kind': 'booking_created',
      'therapist_id': _otherTherapistId,
      'verified': null,
      'actor_id': null,
      'appointment_id': 'b2c3d4e5-f6a7-4890-9bcd-ef0123456789',
    },
  ];

  Matcher denied(bool value) => throwsA(
    isA<ConnectedTherapyAdminFailure>().having(
      (failure) => failure.accessDenied,
      'accessDenied',
      value,
    ),
  );

  test('loads candidates then events in server order', () async {
    final fixture = _ReplyFixture(
      respond: (path) => switch (path) {
        '/admin/therapists' => (200, candidates()),
        '/admin/audit' => (200, audit()),
        _ => (404, null),
      },
    );
    final snapshot = await create(fixture).load();

    expect(
      [for (final call in fixture.calls) (call.method, call.path)],
      [('GET', '/admin/therapists'), ('GET', '/admin/audit')],
    );
    expect(snapshot.candidates.map((item) => item.title), [
      'Dr. Lin',
      'Dr. Omar',
    ]);
    expect(snapshot.candidates.map((item) => item.verified), [true, false]);
    expect(snapshot.events.map((event) => event.id), ['9', '4']);
    expect(snapshot.events.map((event) => event.kind), [
      TherapyAdminAuditKind.therapistVerificationChanged,
      TherapyAdminAuditKind.bookingCreated,
    ]);
  });

  test('posts verified false with the exact client payload', () async {
    final fixture = _ReplyFixture(
      respond: (path) => switch (path) {
        '/admin/therapists' => (200, candidates()),
        '/admin/audit' => (200, audit()),
        '/admin/therapists/$_therapistId/verification' => (
          200,
          {'verified': false},
        ),
        _ => (404, null),
      },
    );
    final repo = create(fixture);
    await repo.load();
    await repo.setVerification(therapistId: _therapistId, verified: false);

    final call = fixture.calls.last;
    expect(call.method, 'POST');
    expect(call.path, '/admin/therapists/$_therapistId/verification');
    expect(call.body, {'verified': false});
  });

  test('403 sets accessDenied', () async {
    final fixture = _ReplyFixture(respond: (_) => (403, {'error': 'denied'}));
    await expectLater(create(fixture).load(), denied(true));
  });

  test('malformed payload leaves accessDenied false', () async {
    final fixture = _ReplyFixture(respond: (_) => (200, 'bad'));
    await expectLater(create(fixture).load(), denied(false));
  });

  test(
    'user change between directory and audit skips the audit request',
    () async {
      late final _ReplyFixture fixture;
      fixture = _ReplyFixture(
        respond: (path) {
          if (path == '/admin/therapists') {
            fixture.userId = 'admin-b';
            return (200, candidates());
          }
          return (200, audit());
        },
      );

      await expectLater(create(fixture).load(), denied(true));
      expect(fixture.calls.map((call) => call.path), ['/admin/therapists']);
    },
  );

  test('user change between load and mutation denies the mutation', () async {
    final fixture = _ReplyFixture(
      respond: (path) => switch (path) {
        '/admin/therapists' => (200, candidates()),
        '/admin/audit' => (200, audit()),
        _ => (200, {'verified': false}),
      },
    );
    final repo = create(fixture);
    await repo.load();
    final loadedCalls = fixture.calls.length;
    fixture.userId = 'admin-b';

    await expectLater(
      repo.setVerification(therapistId: _therapistId, verified: false),
      denied(true),
    );
    expect(fixture.calls, hasLength(loadedCalls));
  });
}

void main() {
  _registerAdminRepositoryTests((fixture) {
    final dio = Dio()..httpClientAdapter = _FixtureHttpAdapter(fixture);
    addTearDown(() => dio.close(force: true));
    final api = ConnectedTherapyApi(
      dio: dio,
      origin: Uri.parse('http://127.0.0.1:3001'),
      readSession: () => (userId: fixture.userId, accessToken: 'test-session'),
    );
    return ConnectedTherapyAdminApiRepository(api);
  });
}

class _FixtureHttpAdapter implements HttpClientAdapter {
  _FixtureHttpAdapter(this.fixture);

  final _ReplyFixture fixture;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    fixture.calls.add((
      method: options.method,
      path: options.uri.path,
      body: options.data,
    ));
    final (status, json) = fixture.respond(options.uri.path);
    return ResponseBody.fromString(
      jsonEncode(json),
      status,
      headers: const {
        'content-type': ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
