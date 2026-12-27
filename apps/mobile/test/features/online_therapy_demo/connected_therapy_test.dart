import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_api.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_repositories.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/domain.dart';
import 'package:flutter_test/flutter_test.dart';

const _appt = '11111111-1111-4111-8111-111111111111';
const _client = '22222222-2222-4222-8222-222222222222';
const _other = '77777777-7777-4777-8777-777777777777';
const _therapist = '33333333-3333-4333-8333-333333333333';
const _slot = '44444444-4444-4444-8444-444444444444';
const _reqA = '55555555-5555-4555-8555-555555555555';
const _reqB = '66666666-6666-4666-8666-666666666666';

final _start = DateTime.utc(2026, 12, 28, 10);
final _end = DateTime.utc(2026, 12, 28, 11);

Map<String, Object?> _row({String clientId = _client}) => {
  'appointment_id': _appt,
  'client_id': clientId,
  'therapist_id': _therapist,
  'starts_at': _start.toIso8601String(),
  'ends_at': _end.toIso8601String(),
  'created_at': DateTime.utc(2026, 12, 27).toIso8601String(),
  'cancelled_at': null,
  'cancel_reason': null,
};

String? _idem(Map<String, dynamic> headers) {
  for (final entry in headers.entries) {
    if (entry.key.toLowerCase() == 'idempotency-key') {
      final value = entry.value;
      return value is List ? value.first.toString() : value?.toString();
    }
  }
  return null;
}

class _Call {
  _Call(this.method, this.uri, this.data, this.headers);
  final String method;
  final Uri uri;
  final Object? data;
  final Map<String, dynamic> headers;
}

class _Adapter implements HttpClientAdapter {
  _Adapter(this.reply);
  final (int, Object?) Function(_Call call) reply;
  final calls = <_Call>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final call = _Call(
      options.method,
      options.uri,
      options.data,
      options.headers,
    );
    calls.add(call);
    final (status, body) = reply(call);
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        'content-type': ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  final origin = Uri.parse('https://therapy.test');
  final fixtureRandomness = DateTime.now().microsecondsSinceEpoch;
  final token = fixtureRandomness.toRadixString(16);

  ConnectedTherapyApi apiFor(_Adapter adapter, String Function() userId) {
    final dio = Dio()..httpClientAdapter = adapter;
    addTearDown(() => dio.close(force: true));
    return ConnectedTherapyApi(
      dio: dio,
      origin: origin,
      readSession: () => (
        userId: userId(),
        accessToken:
            // generated fixture
            token,
      ),
    );
  }

  Future<Appointment> create(ConnectedTherapyAppointmentRepository repo) {
    return repo.createAppointment(
      therapistId: _therapist,
      startAt: _start,
      endAt: _end,
      slotId: _slot,
    );
  }

  test(
    '503 after persisted POST reuses Idempotency-Key then confirms id',
    () async {
      var gets = 0;
      final adapter = _Adapter((call) {
        if (call.method == 'POST' && call.uri.path.endsWith('/appointments')) {
          return (200, <String, Object?>{'id': _appt});
        }
        if (call.method == 'GET' && call.uri.path.endsWith('/appointments')) {
          gets++;
          if (gets == 1) return (503, {'code': 'upstream_unavailable'});
          return (200, [_row()]);
        }
        return (404, {'code': 'missing'});
      });
      final repo = ConnectedTherapyAppointmentRepository(
        apiFor(adapter, () => _client),
        () => _reqA,
      );

      await expectLater(
        create(repo),
        throwsA(
          isA<ConnectedTherapyFailure>().having(
            (failure) => failure.code,
            'code',
            'upstream_unavailable',
          ),
        ),
      );
      final created = await create(repo);
      final posts = adapter.calls
          .where((call) => call.method == 'POST')
          .toList();
      expect(posts, hasLength(2));
      expect(_idem(posts[0].headers), isNotNull);
      expect(
        _idem(posts[1].headers)!.toLowerCase(),
        _idem(posts[0].headers)!.toLowerCase(),
      );
      expect(created.id, _appt);
    },
  );

  test(
    'identity change rejects old-account data and denies the old repository',
    () async {
      var userId = _client;
      final adapter = _Adapter((call) {
        userId = _other;
        if (call.method == 'GET' && call.uri.path.endsWith('/appointments')) {
          return (200, [_row(clientId: _client)]);
        }
        return (200, <String, Object?>{'id': _appt});
      });
      final repo = ConnectedTherapyAppointmentRepository(
        apiFor(adapter, () => userId),
        () => _reqA,
      );

      await expectLater(
        create(repo),
        throwsA(
          isA<ConnectedTherapyFailure>().having(
            (failure) => failure.code,
            'code',
            'not_authenticated',
          ),
        ),
      );
      final before = adapter.calls.length;
      await expectLater(
        create(repo),
        throwsA(
          isA<ConnectedTherapyFailure>().having(
            (failure) => failure.code,
            'code',
            'not_authenticated',
          ),
        ),
      );
      expect(adapter.calls.length, before);
    },
  );

  test(
    '409 slot_unavailable uses a new request id on the next attempt',
    () async {
      var posts = 0;
      final keys = <String?>[];
      final adapter = _Adapter((call) {
        if (call.method == 'POST' && call.uri.path.endsWith('/appointments')) {
          keys.add(_idem(call.headers));
          posts++;
          if (posts == 1) return (409, {'code': 'slot_unavailable'});
          return (200, <String, Object?>{'id': _appt});
        }
        if (call.method == 'GET' && call.uri.path.endsWith('/appointments')) {
          return (200, [_row()]);
        }
        return (404, {'code': 'missing'});
      });
      final ids = [_reqA, _reqB];
      var index = 0;
      final repo = ConnectedTherapyAppointmentRepository(
        apiFor(adapter, () => _client),
        () => ids[index++],
      );

      await expectLater(
        create(repo),
        throwsA(
          isA<ConnectedTherapyFailure>().having(
            (failure) => failure.code,
            'code',
            'slot_unavailable',
          ),
        ),
      );
      final created = await create(repo);
      expect(keys, hasLength(2));
      expect(keys[1], isNot(keys[0]));
      expect(created.id, _appt);
    },
  );
}
