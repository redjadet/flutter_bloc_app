import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_api.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_call_api_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/call_session.dart';
import 'package:flutter_test/flutter_test.dart';

const appointment = 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa';
const grant = 'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb';

void main() {
  late _Adapter adapter;
  late Dio dio;
  late String user;
  late ConnectedTherapyCallApiRepository repository;

  setUp(() {
    user = 'client-a';
    adapter = _Adapter();
    dio = Dio()..httpClientAdapter = adapter;
    repository = ConnectedTherapyCallApiRepository(
      ConnectedTherapyApi(
        dio: dio,
        origin: Uri.parse('http://127.0.0.1:3001'),
        readSession: () => (userId: user, accessToken: 'synthetic'),
      ),
    );
  });
  tearDown(() => dio.close(force: true));

  test('issues and validates before connecting the simulation', () async {
    final session = await repository.createSession(appointmentId: appointment);
    expect(session.joinStatus, CallJoinStatus.preparing);
    expect(session.provider, CallProvider.simulated);
    final joined = await repository.join(callSessionId: session.id);
    expect(joined.appointmentId, appointment);
    expect(joined.joinStatus, CallJoinStatus.connected);
    expect(adapter.paths, [
      '/appointments/$appointment/video-access',
      '/video-access/$grant/validate',
    ]);
  });

  test('invalid ids and unknown grants do not reach the server', () async {
    await expectLater(
      repository.createSession(appointmentId: '../admin'),
      throwsA(isA<ConnectedTherapyFailure>()),
    );
    await expectLater(
      repository.join(callSessionId: grant),
      throwsA(isA<ConnectedTherapyFailure>()),
    );
    expect(adapter.paths, isEmpty);
  });

  test('malformed grants and denied validation fail closed', () async {
    adapter.response = (200, {'grantId': grant, 'expiresAt': 'invalid'});
    await expectLater(
      repository.createSession(appointmentId: appointment),
      throwsA(isA<ConnectedTherapyFailure>()),
    );
    adapter.response = null;
    final session = await repository.createSession(appointmentId: appointment);
    adapter.response = (404, {'code': 'appointment_not_found'});
    await expectLater(
      repository.join(callSessionId: session.id),
      throwsA(isA<ConnectedTherapyFailure>()),
    );
    adapter.response = null;
    await repository.createSession(appointmentId: appointment);
    adapter.response = (200, {'valid': false});
    await expectLater(
      repository.join(callSessionId: session.id),
      throwsA(isA<ConnectedTherapyFailure>()),
    );
  });

  test('account change during issuance discards the response', () async {
    final gate = Completer<void>();
    adapter.gate = gate.future;
    final pending = repository.createSession(appointmentId: appointment);
    await adapter.requestStarted.future;
    user = 'client-b';
    gate.complete();
    await expectLater(pending, throwsA(isA<ConnectedTherapyFailure>()));
    await expectLater(
      repository.join(callSessionId: grant),
      throwsA(isA<ConnectedTherapyFailure>()),
    );
  });

  test('account change during validation clears the saved grant', () async {
    final session = await repository.createSession(appointmentId: appointment);
    final gate = Completer<void>();
    adapter.requestStarted = Completer<void>();
    adapter.gate = gate.future;
    final pending = repository.join(callSessionId: session.id);
    await adapter.requestStarted.future;
    user = 'client-b';
    gate.complete();
    await expectLater(pending, throwsA(isA<ConnectedTherapyFailure>()));
    user = 'client-a';
    await expectLater(
      repository.join(callSessionId: session.id),
      throwsA(isA<ConnectedTherapyFailure>()),
    );
    expect(adapter.paths, hasLength(2));
  });

  test('a late issuance cannot replace a newer session', () async {
    final gate = Completer<void>();
    adapter.gate = gate.future;
    final pending = repository.createSession(appointmentId: appointment);
    await adapter.requestStarted.future;
    adapter.gate = null;
    final newer = await repository.createSession(appointmentId: appointment);
    final rejected = expectLater(
      pending,
      throwsA(isA<ConnectedTherapyFailure>()),
    );
    gate.complete();
    await rejected;
    expect(
      (await repository.join(callSessionId: newer.id)).joinStatus,
      CallJoinStatus.connected,
    );
  });
}

class _Adapter implements HttpClientAdapter {
  final paths = <String>[];
  (int, Object)? response;
  Future<void>? gate;
  Completer<void> requestStarted = Completer<void>();

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    paths.add(options.uri.path);
    if (!requestStarted.isCompleted) requestStarted.complete();
    final wait = gate;
    if (wait != null) await wait;
    final (status, body) =
        response ??
        (options.uri.path.endsWith('/validate')
            ? (200, {'valid': true})
            : (200, {'grantId': grant, 'expiresAt': '2030-01-01T00:00:00Z'}));
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: const {
        'content-type': ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
