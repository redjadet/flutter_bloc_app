import 'package:flutter_bloc_app/features/online_therapy_demo/domain/message.dart';

const _asciiWhitespace = <int>{0x20, 0x09, 0x0A, 0x0B, 0x0C, 0x0D};

String normalizeTherapyMessageBody(String raw) {
  var start = 0;
  var end = raw.length;
  while (start < end && _asciiWhitespace.contains(raw.codeUnitAt(start))) {
    start++;
  }
  while (end > start && _asciiWhitespace.contains(raw.codeUnitAt(end - 1))) {
    end--;
  }
  return raw.substring(start, end);
}

bool isValidTherapyMessageBody(String normalized) {
  final length = normalized.runes.length;
  return length >= 1 && length <= 2000;
}

class ConnectedTherapyMessagingState {
  const new({
    this.messages = const <Message>[],
    this.busy = false,
    this.inaccessible = false,
    this.loadFailed = false,
    this.sendFailed = false,
    this.sendRejected = false,
    this.pendingBody,
    this.pendingRequestId,
    this.receiptId,
  });

  final List<Message> messages;
  final bool busy;
  final bool inaccessible;
  final bool loadFailed;
  final bool sendFailed;
  final bool sendRejected;
  final String? pendingBody;
  final String? pendingRequestId;
  final String? receiptId;

  bool get composerLocked => inaccessible || pendingRequestId != null || busy;
}
