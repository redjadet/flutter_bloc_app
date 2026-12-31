import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_api.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_messaging_api_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/connected_therapy_messaging_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/message.dart';
import 'package:flutter_test/flutter_test.dart';

const _appointmentId = 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa';
const _otherAppointmentId = 'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb';
const _messageId = 'cccccccc-cccc-4ccc-8ccc-cccccccccccc';
const _senderId = 'dddddddd-dddd-4ddd-8ddd-dddddddddddd';
const _requestId = 'eeeeeeee-eeee-4eee-8eee-eeeeeeeeeeee';

class _ReplyFixture {
  _ReplyFixture({required this.respond});

  String userId = 'client-a';
  final calls =
      <
        ({
          String method,
          String path,
          Object? body,
          Map<String, dynamic> headers,
        })
      >[];
  final (int, Object?) Function(String method, String path) respond;
}

ConnectedTherapyMessagingApiRepository _create(_ReplyFixture fixture) {
  final dio = Dio()..httpClientAdapter = _FixtureHttpAdapter(fixture);
  addTearDown(() => dio.close(force: true));
  final api = ConnectedTherapyApi(
    dio: dio,
    origin: Uri.parse('http://127.0.0.1:3001'),
    readSession: () => (userId: fixture.userId, accessToken: 'test-session'),
  );
  return ConnectedTherapyMessagingApiRepository(api);
}

Matcher failure(ConnectedTherapyMessagingFailureKind kind) => throwsA(
  isA<ConnectedTherapyMessagingFailure>().having(
    (error) => error.kind,
    'kind',
    kind,
  ),
);

Object _row({
  String id = _messageId,
  String appointmentId = _appointmentId,
  String body = 'Hello',
}) => {
  'id': id,
  'appointment_id': appointmentId,
  'sender_id': _senderId,
  'body': body,
  'sent_at': '2026-04-01T09:15:30.000Z',
};

void main() {
  test('maps GET array rows and preserves newest-first order', () async {
    final fixture = _ReplyFixture(
      respond: (method, path) {
        expect(method, 'GET');
        expect(path, '/appointments/$_appointmentId/messages');
        return (
          200,
          [
            _row(id: _messageId, body: 'Newest'),
            _row(id: 'ffffffff-ffff-4fff-8fff-ffffffffffff', body: 'Older'),
          ],
        );
      },
    );

    final messages = await _create(fixture).listMessages(_appointmentId);

    expect(messages, hasLength(2));
    expect(messages.first.body, 'Newest');
    expect(messages.first.conversationId, _appointmentId);
    expect(messages.first.senderId, _senderId);
    expect(messages.first.deliveryStatus, MessageDeliveryStatus.sent);
    expect(messages.first.retryCount, 0);
    expect(messages.first.sentAt, DateTime.parse('2026-04-01T09:15:30.000Z'));
    expect(messages.last.body, 'Older');
  });

  test('POST returns receipt id and sends Idempotency-Key', () async {
    final fixture = _ReplyFixture(
      respond: (method, path) {
        expect(method, 'POST');
        expect(path, '/appointments/$_appointmentId/messages');
        return (200, {'id': _messageId});
      },
    );

    final receipt = await _create(fixture)
        .sendMessage(_appointmentId, 'Hello', requestId: _requestId);

    expect(receipt, _messageId);
    expect(fixture.calls, hasLength(1));
    expect(fixture.calls.single.body, {'body': 'Hello'});
    expect(
      fixture.calls.single.headers['Idempotency-Key'] ??
          fixture.calls.single.headers['idempotency-key'],
      _requestId,
    );
  });

  test('POST receipt is not treated as a message list', () async {
    final fixture = _ReplyFixture(
      respond: (method, path) =>
          method == 'POST' ? (200, {'id': _messageId}) : (200, [_row()]),
    );
    final repo = _create(fixture);

    final receipt = await repo.sendMessage(
      _appointmentId,
      'Hello',
      requestId: _requestId,
    );
    expect(receipt, _messageId);
    expect(fixture.calls.map((call) => call.method), ['POST']);

    final messages = await repo.listMessages(_appointmentId);
    expect(messages.single.id, _messageId);
    expect(fixture.calls.map((call) => call.method), ['POST', 'GET']);
  });

  test('malformed GET payload is unavailable', () async {
    final fixture = _ReplyFixture(
      respond: (method, path) => (200, {'id': _messageId}),
    );
    await expectLater(
      _create(fixture).listMessages(_appointmentId),
      failure(ConnectedTherapyMessagingFailureKind.unavailable),
    );
  });

  test('row from another thread is unavailable', () async {
    final fixture = _ReplyFixture(
      respond: (method, path) =>
          (200, [_row(appointmentId: _otherAppointmentId)]),
    );
    await expectLater(
      _create(fixture).listMessages(_appointmentId),
      failure(ConnectedTherapyMessagingFailureKind.unavailable),
    );
  });

  test('malformed POST receipt is unavailable', () async {
    final fixture = _ReplyFixture(
      respond: (method, path) => (200, [_messageId]),
    );
    await expectLater(
      _create(fixture)
          .sendMessage(_appointmentId, 'Hello', requestId: _requestId),
      failure(ConnectedTherapyMessagingFailureKind.unavailable),
    );
  });

  test('not_authenticated with null status denies the thread', () async {
    final fixture = _ReplyFixture(respond: (method, path) => (200, [_row()]));
    final dio = Dio()..httpClientAdapter = _FixtureHttpAdapter(fixture);
    addTearDown(() => dio.close(force: true));
    var token = 'test-session';
    final api = ConnectedTherapyApi(
      dio: dio,
      origin: Uri.parse('http://127.0.0.1:3001'),
      readSession: () => token.isEmpty
          ? (userId: fixture.userId, accessToken: '')
          : (userId: fixture.userId, accessToken: token),
    );
    final repo = ConnectedTherapyMessagingApiRepository(api);
    token = '';
    await expectLater(
      repo.listMessages(_appointmentId),
      failure(ConnectedTherapyMessagingFailureKind.inaccessible),
    );
    expect(fixture.calls, isEmpty);
  });

  test('404 and not_authenticated deny the thread', () async {
    final missing = _ReplyFixture(respond: (method, path) => (404, null));
    await expectLater(
      _create(missing).listMessages(_appointmentId),
      failure(ConnectedTherapyMessagingFailureKind.inaccessible),
    );

    final unauthenticated = _ReplyFixture(
      respond: (method, path) => (401, {'code': 'not_authenticated'}),
    );
    await expectLater(
      _create(unauthenticated).listMessages(_appointmentId),
      failure(ConnectedTherapyMessagingFailureKind.inaccessible),
    );
  });

  test('invalid_input is a definitive rejection', () async {
    final fixture = _ReplyFixture(
      respond: (method, path) => (400, {'code': 'invalid_input'}),
    );
    await expectLater(
      _create(fixture)
          .sendMessage(_appointmentId, 'Hello', requestId: _requestId),
      failure(ConnectedTherapyMessagingFailureKind.rejected),
    );
  });

  test('400 and 409 are definitive rejections', () async {
    final badRequest = _ReplyFixture(respond: (method, path) => (400, null));
    await expectLater(
      _create(badRequest)
          .sendMessage(_appointmentId, 'Hello', requestId: _requestId),
      failure(ConnectedTherapyMessagingFailureKind.rejected),
    );

    final conflict = _ReplyFixture(
      respond: (method, path) => (409, {'code': 'request_conflict'}),
    );
    await expectLater(
      _create(conflict)
          .sendMessage(_appointmentId, 'Hello', requestId: _requestId),
      failure(ConnectedTherapyMessagingFailureKind.rejected),
    );
  });

  test('403 and bound-user loss deny the thread', () async {
    final forbidden = _ReplyFixture(
      respond: (method, path) => (403, {'error': 'denied'}),
    );
    await expectLater(
      _create(forbidden).listMessages(_appointmentId),
      failure(ConnectedTherapyMessagingFailureKind.inaccessible),
    );

    final fixture = _ReplyFixture(respond: (method, path) => (200, [_row()]));
    final repo = _create(fixture);
    fixture.userId = '';
    await expectLater(
      repo.listMessages(_appointmentId),
      failure(ConnectedTherapyMessagingFailureKind.inaccessible),
    );
    expect(fixture.calls, isEmpty);
  });

  test('unsafe appointment id never hits the API', () async {
    final fixture = _ReplyFixture(
      respond: (method, path) => (200, <Object?>[]),
    );
    await expectLater(
      _create(fixture).listMessages('../admin'),
      failure(ConnectedTherapyMessagingFailureKind.unavailable),
    );
    expect(fixture.calls, isEmpty);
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
      headers: Map<String, dynamic>.from(options.headers),
    ));
    final (status, json) = fixture.respond(options.method, options.uri.path);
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
