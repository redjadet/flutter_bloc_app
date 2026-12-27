import 'dart:async';

import 'package:flutter_bloc_app/features/online_therapy_demo/domain/connected_therapy_messaging_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/message.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/cubit/connected_therapy_messaging_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

const _appointmentId = 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa';

Message _message(String id, String body) => Message(
  id: id,
  conversationId: _appointmentId,
  senderId: 'sender-1',
  body: body,
  sentAt: DateTime.utc(2026, 4, 1, 9),
  deliveryStatus: MessageDeliveryStatus.sent,
  retryCount: 0,
);

class _FakeMessaging implements ConnectedTherapyMessagingRepository {
  List<Message> messages = [_message('msg-1', 'Listed')];
  Object? listError;
  Object? sendError;
  String receiptId = 'receipt-1';
  Completer<List<Message>>? listHold;
  Completer<String>? sendHold;
  final sent = <({String body, String requestId})>[];
  int listCalls = 0;

  @override
  Future<List<Message>> listMessages(String appointmentId) async {
    listCalls++;
    final hold = listHold;
    if (hold != null) return hold.future;
    final error = listError;
    if (error != null) throw error;
    return messages;
  }

  @override
  Future<String> sendMessage(
    String appointmentId,
    String body, {
    required String requestId,
  }) async {
    sent.add((body: body, requestId: requestId));
    final hold = sendHold;
    if (hold != null) return hold.future;
    final error = sendError;
    if (error != null) throw error;
    return receiptId;
  }
}

ConnectedTherapyMessagingCubit _cubit(
  _FakeMessaging repo, {
  List<String>? keys,
}) {
  var index = 0;
  final generated = keys ?? <String>['key-1', 'key-2'];
  return ConnectedTherapyMessagingCubit(
    repository: repo,
    appointmentId: _appointmentId,
    createRequestId: () => generated[index++],
  );
}

void main() {
  test('refresh loads and deduplicates by message id', () async {
    final repo = _FakeMessaging()
      ..messages = [
        _message('msg-1', 'Newest'),
        _message('msg-1', 'Duplicate'),
        _message('msg-2', 'Older'),
      ];
    final cubit = _cubit(repo);
    addTearDown(cubit.close);

    await cubit.refresh();

    expect(cubit.state.messages.map((message) => message.id), [
      'msg-1',
      'msg-2',
    ]);
    expect(cubit.state.messages.first.body, 'Newest');
  });

  test('POST receipt stays visible when follow-up GET fails', () async {
    final repo = _FakeMessaging();
    final cubit = _cubit(repo);
    addTearDown(cubit.close);
    await cubit.refresh();

    repo
      ..listError = const ConnectedTherapyMessagingFailure(
        ConnectedTherapyMessagingFailureKind.unavailable,
      )
      ..receiptId = 'receipt-9';
    await cubit.send('  Hello\n');

    expect(repo.sent.single.body, 'Hello');
    expect(cubit.state.receiptId, 'receipt-9');
    expect(cubit.state.loadFailed, isTrue);
    expect(cubit.state.sendFailed, isFalse);
    expect(cubit.state.messages.single.body, 'Listed');
    expect(cubit.state.pendingRequestId, isNull);
  });

  test('transient send failure keeps the same retry key', () async {
    final repo = _FakeMessaging()
      ..sendError = const ConnectedTherapyMessagingFailure(
        ConnectedTherapyMessagingFailureKind.unavailable,
      );
    final cubit = _cubit(repo);
    addTearDown(cubit.close);

    await cubit.send('Hello');
    expect(cubit.state.pendingRequestId, 'key-1');
    expect(cubit.state.pendingBody, 'Hello');
    expect(cubit.state.sendFailed, isTrue);

    repo.sendError = null;
    await cubit.send('Changed');
    expect(repo.sent, hasLength(1));

    await cubit.retryPending();
    expect(repo.sent.map((item) => item.requestId), ['key-1', 'key-1']);
    expect(cubit.state.receiptId, 'receipt-1');
    expect(cubit.state.pendingRequestId, isNull);
  });

  test('double retry while busy reuses the same key once', () async {
    final repo = _FakeMessaging()
      ..sendError = const ConnectedTherapyMessagingFailure(
        ConnectedTherapyMessagingFailureKind.unavailable,
      );
    final cubit = _cubit(repo);
    addTearDown(cubit.close);

    await cubit.send('Hello');
    expect(cubit.state.pendingRequestId, 'key-1');

    final hold = Completer<String>();
    repo
      ..sendError = null
      ..sendHold = hold;
    final first = cubit.retryPending();
    await Future<void>.delayed(Duration.zero);
    await cubit.retryPending();
    expect(repo.sent, hasLength(2));
    hold.complete('receipt-1');
    await first;

    expect(repo.sent.map((item) => item.requestId), ['key-1', 'key-1']);
    expect(cubit.state.receiptId, 'receipt-1');
    expect(cubit.state.pendingRequestId, isNull);
  });

  test('definitive rejection allows a new key', () async {
    final repo = _FakeMessaging()
      ..sendError = const ConnectedTherapyMessagingFailure(
        ConnectedTherapyMessagingFailureKind.rejected,
      );
    final cubit = _cubit(repo);
    addTearDown(cubit.close);

    await cubit.send('Hello');
    expect(cubit.state.sendRejected, isTrue);
    expect(cubit.state.pendingRequestId, isNull);
    expect(cubit.state.receiptId, isNull);

    repo.sendError = null;
    await cubit.send('Hello again');
    expect(repo.sent.map((item) => item.requestId), ['key-1', 'key-2']);
  });

  test('denial clears messages and pending send', () async {
    final repo = _FakeMessaging()
      ..sendError = const ConnectedTherapyMessagingFailure(
        ConnectedTherapyMessagingFailureKind.unavailable,
      );
    final cubit = _cubit(repo);
    addTearDown(cubit.close);
    await cubit.refresh();
    await cubit.send('Hello');
    expect(cubit.state.pendingRequestId, isNotNull);

    repo.listError = const ConnectedTherapyMessagingFailure(
      ConnectedTherapyMessagingFailureKind.inaccessible,
    );
    await cubit.refresh();

    expect(cubit.state.inaccessible, isTrue);
    expect(cubit.state.messages, isEmpty);
    expect(cubit.state.pendingRequestId, isNull);
    expect(cubit.state.pendingBody, isNull);
    expect(cubit.state.receiptId, isNull);
  });

  test('follow-up GET denial clears messages after a receipt', () async {
    final repo = _FakeMessaging();
    final cubit = _cubit(repo);
    addTearDown(cubit.close);
    await cubit.refresh();

    repo.listError = const ConnectedTherapyMessagingFailure(
      ConnectedTherapyMessagingFailureKind.inaccessible,
    );
    await cubit.send('Hello');

    expect(cubit.state.inaccessible, isTrue);
    expect(cubit.state.messages, isEmpty);
    expect(cubit.state.receiptId, isNull);
  });

  test('late list completion after close is ignored', () async {
    final hold = Completer<List<Message>>();
    final repo = _FakeMessaging()..listHold = hold;
    final cubit = _cubit(repo);

    final pending = cubit.refresh();
    await Future<void>.delayed(Duration.zero);
    await cubit.close();
    hold.complete([_message('msg-late', 'Late')]);
    await pending;

    expect(cubit.state.messages, isEmpty);
  });
}
