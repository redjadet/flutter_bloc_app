import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_api.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/connected_therapy_messaging_repository.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/message.dart';

final RegExp _uuidPattern = RegExp(
  r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
);

/// HTTP adapter for [ConnectedTherapyMessagingRepository].
class ConnectedTherapyMessagingApiRepository
    implements ConnectedTherapyMessagingRepository {
  /// Captures the user ID when this adapter is bound to the API.
  new(this._api) : _boundUserId = _api.userId;

  final ConnectedTherapyApi _api;
  final String? _boundUserId;

  @override
  Future<List<Message>> listMessages(String appointmentId) async {
    final path = _messagesPath(appointmentId);
    final response = await _request(() => _api.get(path));
    final messages = _readMessages(response, appointmentId);
    _requireSameBoundUser();
    return List<Message>.unmodifiable(messages);
  }

  @override
  Future<String> sendMessage(
    String appointmentId,
    String body, {
    required String requestId,
  }) async {
    if (!_isUuid(requestId)) {
      throw const ConnectedTherapyMessagingFailure(
        ConnectedTherapyMessagingFailureKind.unavailable,
      );
    }
    final path = _messagesPath(appointmentId);
    final response = await _request(
      () => _api.post(path, <String, Object?>{
        'body': body,
      }, requestId: requestId),
    );
    final id = _readReceiptId(response);
    _requireSameBoundUser();
    return id;
  }

  String _messagesPath(String appointmentId) {
    if (!_isUuid(appointmentId)) {
      throw const ConnectedTherapyMessagingFailure(
        ConnectedTherapyMessagingFailureKind.unavailable,
      );
    }
    return '/appointments/${Uri.encodeComponent(appointmentId)}/messages';
  }

  Future<Object?> _request(Future<Object?> Function() send) async {
    _requireSameBoundUser();
    try {
      final response = await send();
      _requireSameBoundUser();
      return response;
    } on ConnectedTherapyFailure catch (error) {
      _requireSameBoundUser();
      throw _mapApiFailure(error);
    }
  }

  void _requireSameBoundUser() {
    final boundUserId = _boundUserId;
    if (boundUserId == null || _api.userId != boundUserId) {
      throw const ConnectedTherapyMessagingFailure(
        ConnectedTherapyMessagingFailureKind.inaccessible,
      );
    }
  }

  ConnectedTherapyMessagingFailure _mapApiFailure(
    ConnectedTherapyFailure error,
  ) {
    final inaccessible =
        error.status == 401 ||
        error.status == 403 ||
        error.status == 404 ||
        error.code == 'not_authenticated' ||
        error.code == 'not_authorized' ||
        error.code == 'appointment_not_found';
    if (inaccessible) {
      return const ConnectedTherapyMessagingFailure(
        ConnectedTherapyMessagingFailureKind.inaccessible,
      );
    }
    if (error.code == 'invalid_input' ||
        error.status == 400 ||
        error.status == 409) {
      return const ConnectedTherapyMessagingFailure(
        ConnectedTherapyMessagingFailureKind.rejected,
      );
    }
    return const ConnectedTherapyMessagingFailure(
      ConnectedTherapyMessagingFailureKind.unavailable,
    );
  }

  List<Message> _readMessages(Object? response, String appointmentId) {
    final rows = _readList(response);
    final messages = <Message>[];
    for (final row in rows) {
      messages.add(_readMessage(_readMap(row), appointmentId));
    }
    return messages;
  }

  Message _readMessage(Map<Object?, Object?> map, String appointmentId) {
    final id = map['id'];
    final rowAppointmentId = map['appointment_id'];
    final senderId = map['sender_id'];
    final body = map['body'];
    final sentAt = map['sent_at'];
    if (id is! String ||
        id.isEmpty ||
        rowAppointmentId is! String ||
        rowAppointmentId != appointmentId ||
        senderId is! String ||
        senderId.isEmpty ||
        body is! String ||
        sentAt is! String) {
      throw const ConnectedTherapyMessagingFailure(
        ConnectedTherapyMessagingFailureKind.unavailable,
      );
    }
    final parsed = DateTime.tryParse(sentAt);
    if (parsed == null) {
      throw const ConnectedTherapyMessagingFailure(
        ConnectedTherapyMessagingFailureKind.unavailable,
      );
    }
    return Message(
      id: id,
      conversationId: rowAppointmentId,
      senderId: senderId,
      body: body,
      sentAt: parsed,
      deliveryStatus: MessageDeliveryStatus.sent,
      retryCount: 0,
    );
  }

  String _readReceiptId(Object? response) {
    final map = _readMap(response);
    final id = map['id'];
    if (id is! String || id.isEmpty) {
      throw const ConnectedTherapyMessagingFailure(
        ConnectedTherapyMessagingFailureKind.unavailable,
      );
    }
    return id;
  }

  List<Object?> _readList(Object? value) {
    if (value is List) {
      return List<Object?>.from(value);
    }
    throw const ConnectedTherapyMessagingFailure(
      ConnectedTherapyMessagingFailureKind.unavailable,
    );
  }

  Map<Object?, Object?> _readMap(Object? value) {
    if (value is Map) {
      return <Object?, Object?>{
        for (final entry in value.entries) entry.key: entry.value,
      };
    }
    throw const ConnectedTherapyMessagingFailure(
      ConnectedTherapyMessagingFailureKind.unavailable,
    );
  }

  bool _isUuid(String value) => _uuidPattern.hasMatch(value);
}
