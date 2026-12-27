/// Admin port for connected-therapy verification and audit.
abstract interface class ConnectedTherapyAdminRepository {
  /// Loads therapist candidates and audit events.
  Future<ConnectedTherapyAdminSnapshot> load();

  /// Sets whether [therapistId] is verified.
  Future<void> setVerification({
    required String therapistId,
    required bool verified,
  });
}

/// Privileged admin snapshot. Adapters supply unmodifiable lists.
class ConnectedTherapyAdminSnapshot {
  const ConnectedTherapyAdminSnapshot({
    required this.candidates,
    required this.events,
  });

  final List<TherapyVerificationCandidate> candidates;

  final List<TherapyAdminAuditEvent> events;
}

/// One therapist that an admin can verify.
class TherapyVerificationCandidate {
  const TherapyVerificationCandidate({
    required this.id,
    required this.title,
    required this.verified,
  });

  final String id;

  final String title;

  final bool verified;
}

/// Kind of admin audit event.
enum TherapyAdminAuditKind {
  /// A booking was created.
  bookingCreated,

  /// A booking was cancelled.
  bookingCancelled,

  /// Therapist verification changed.
  therapistVerificationChanged,
}

/// One admin audit event.
class TherapyAdminAuditEvent {
  const TherapyAdminAuditEvent({
    required this.id,
    required this.occurredAt,
    required this.kind,
    this.therapistId,
    this.verified,
  });

  final String id;

  final DateTime occurredAt;

  final TherapyAdminAuditKind kind;

  final String? therapistId;

  final bool? verified;
}

/// Sanitized admin failure with a stable description.
class ConnectedTherapyAdminFailure implements Exception {
  const ConnectedTherapyAdminFailure({required this.accessDenied});

  final bool accessDenied;

  @override
  String toString() => 'ConnectedTherapyAdminFailure';
}
