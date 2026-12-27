import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/connected_therapy_messaging_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/message.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/presentation/cubit/connected_therapy_messaging_state.dart';

class ConnectedTherapyMessagingCubit
    extends Cubit<ConnectedTherapyMessagingState> {
  new({
    required this._repository,
    required this.appointmentId,
    required this._createRequestId,
  }) : super(const ConnectedTherapyMessagingState());

  final ConnectedTherapyMessagingRepository _repository;
  final String appointmentId;
  final String Function() _createRequestId;

  Future<void> refresh() {
    if (_blocked) return Future<void>.value();
    return _loadMessages();
  }

  Future<void> send(String rawBody) {
    if (_blocked || state.pendingRequestId != null) {
      return Future<void>.value();
    }
    final normalized = normalizeTherapyMessageBody(rawBody);
    if (!isValidTherapyMessageBody(normalized)) {
      emit(
        ConnectedTherapyMessagingState(
          messages: state.messages,
          loadFailed: state.loadFailed,
          receiptId: state.receiptId,
          sendRejected: true,
        ),
      );
      return Future<void>.value();
    }
    return _send(normalized, _createRequestId());
  }

  Future<void> retryPending() {
    final pendingBody = state.pendingBody;
    final pendingRequestId = state.pendingRequestId;
    if (_blocked || pendingBody == null || pendingRequestId == null) {
      return Future<void>.value();
    }
    return _send(pendingBody, pendingRequestId);
  }

  void discardPending() {
    if (isClosed || state.busy || state.pendingRequestId == null) {
      return;
    }
    emit(
      ConnectedTherapyMessagingState(
        messages: state.messages,
        loadFailed: state.loadFailed,
        receiptId: state.receiptId,
      ),
    );
  }

  bool get _blocked => isClosed || state.inaccessible || state.busy;

  Future<void> _loadMessages({String? receiptId}) async {
    if (isClosed || state.inaccessible) return;
    emit(
      ConnectedTherapyMessagingState(
        messages: state.messages,
        busy: true,
        loadFailed: state.loadFailed,
        sendFailed: receiptId == null && state.sendFailed,
        sendRejected: receiptId == null && state.sendRejected,
        pendingBody: receiptId == null ? state.pendingBody : null,
        pendingRequestId: receiptId == null ? state.pendingRequestId : null,
        receiptId: receiptId ?? state.receiptId,
      ),
    );
    try {
      final messages = await _repository.listMessages(appointmentId);
      if (isClosed) return;
      emit(
        ConnectedTherapyMessagingState(
          messages: _dedupe(messages),
          sendFailed: state.sendFailed,
          sendRejected: state.sendRejected,
          pendingBody: receiptId == null ? state.pendingBody : null,
          pendingRequestId: receiptId == null ? state.pendingRequestId : null,
          receiptId: receiptId ?? state.receiptId,
        ),
      );
    } on ConnectedTherapyMessagingFailure catch (failure) {
      if (isClosed) return;
      if (failure.accessDenied) {
        emit(const ConnectedTherapyMessagingState(inaccessible: true));
        return;
      }
      _emitLoadFailed(receiptId);
    } on Object {
      if (isClosed) return;
      _emitLoadFailed(receiptId);
    }
  }

  void _emitLoadFailed(String? receiptId) {
    emit(
      ConnectedTherapyMessagingState(
        messages: state.messages,
        loadFailed: true,
        sendFailed: receiptId == null && state.sendFailed,
        sendRejected: receiptId == null && state.sendRejected,
        pendingBody: receiptId == null ? state.pendingBody : null,
        pendingRequestId: receiptId == null ? state.pendingRequestId : null,
        receiptId: receiptId ?? state.receiptId,
      ),
    );
  }

  Future<void> _send(String normalized, String requestId) async {
    if (isClosed || state.inaccessible) return;
    emit(
      ConnectedTherapyMessagingState(
        messages: state.messages,
        busy: true,
        loadFailed: state.loadFailed,
        pendingBody: normalized,
        pendingRequestId: requestId,
        receiptId: state.receiptId,
      ),
    );
    try {
      final receiptId = await _repository.sendMessage(
        appointmentId,
        normalized,
        requestId: requestId,
      );
      if (isClosed) return;
      await _loadMessages(receiptId: receiptId);
    } on ConnectedTherapyMessagingFailure catch (failure) {
      if (isClosed) return;
      if (failure.accessDenied) {
        emit(const ConnectedTherapyMessagingState(inaccessible: true));
        return;
      }
      if (failure.kind == ConnectedTherapyMessagingFailureKind.rejected) {
        emit(
          ConnectedTherapyMessagingState(
            messages: state.messages,
            loadFailed: state.loadFailed,
            sendRejected: true,
            receiptId: state.receiptId,
          ),
        );
        return;
      }
      _emitSendFailed(normalized, requestId);
    } on Object {
      if (isClosed) return;
      _emitSendFailed(normalized, requestId);
    }
  }

  void _emitSendFailed(String normalized, String requestId) {
    emit(
      ConnectedTherapyMessagingState(
        messages: state.messages,
        loadFailed: state.loadFailed,
        sendFailed: true,
        pendingBody: normalized,
        pendingRequestId: requestId,
        receiptId: state.receiptId,
      ),
    );
  }

  List<Message> _dedupe(List<Message> messages) {
    final seen = <String>{};
    final unique = <Message>[];
    for (final message in messages) {
      if (seen.add(message.id)) unique.add(message);
    }
    return List<Message>.unmodifiable(unique);
  }
}
