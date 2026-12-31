import 'package:flutter_bloc_app/features/online_therapy_demo/domain/message.dart';

enum ConnectedTherapyMessagingFailureKind {
  inaccessible,
  rejected,
  unavailable,
}

class ConnectedTherapyMessagingFailure implements Exception {
  const new(this.kind);

  final ConnectedTherapyMessagingFailureKind kind;

  bool get accessDenied =>
      kind == ConnectedTherapyMessagingFailureKind.inaccessible;
}

/// Account-bound appointment thread access.
abstract interface class ConnectedTherapyMessagingRepository {
  Future<List<Message>> listMessages(String appointmentId);

  Future<String> sendMessage(
    String appointmentId,
    String body, {
    required String requestId,
  });
}
