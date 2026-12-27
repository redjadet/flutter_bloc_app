import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_api.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/connected_therapy_admin_repository.dart';

final RegExp _uuidPattern = RegExp(
  r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
);

/// HTTP adapter for [ConnectedTherapyAdminRepository].
class ConnectedTherapyAdminApiRepository
    implements ConnectedTherapyAdminRepository {
  /// Binds [api] and captures the current user id.
  ConnectedTherapyAdminApiRepository(this._api) : _boundUserId = _api.userId;

  final ConnectedTherapyApi _api;
  final String? _boundUserId;

  @override
  Future<ConnectedTherapyAdminSnapshot> load() async {
    final therapistsResponse = await _request(
      () => _api.get('/admin/therapists'),
    );
    final candidates = _readCandidates(therapistsResponse);
    final auditResponse = await _request(() => _api.get('/admin/audit'));
    final events = _readEvents(auditResponse);
    _requireSameBoundUser();
    return ConnectedTherapyAdminSnapshot(
      candidates: List<TherapyVerificationCandidate>.unmodifiable(candidates),
      events: List<TherapyAdminAuditEvent>.unmodifiable(events),
    );
  }

  @override
  Future<void> setVerification({
    required String therapistId,
    required bool verified,
  }) async {
    if (!_isUuid(therapistId)) {
      throw const ConnectedTherapyAdminFailure(accessDenied: false);
    }
    final encodedId = Uri.encodeComponent(therapistId);
    final response = await _request(
      () => _api.post(
        '/admin/therapists/$encodedId/verification',
        <String, Object?>{'verified': verified},
      ),
    );
    final echoed = _readMap(response)['verified'];
    if (echoed is! bool || echoed != verified) {
      throw const ConnectedTherapyAdminFailure(accessDenied: false);
    }
    _requireSameBoundUser();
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
      throw const ConnectedTherapyAdminFailure(accessDenied: true);
    }
  }

  ConnectedTherapyAdminFailure _mapApiFailure(ConnectedTherapyFailure error) {
    final accessDenied =
        error.status == 401 ||
        error.status == 403 ||
        error.code == 'not_authenticated' ||
        error.code == 'not_authorized';
    return ConnectedTherapyAdminFailure(accessDenied: accessDenied);
  }

  List<TherapyVerificationCandidate> _readCandidates(Object? response) {
    final rows = _readList(response);
    final candidates = <TherapyVerificationCandidate>[];
    for (final row in rows) {
      final map = _readMap(row);
      final id = map['id'];
      final title = map['title'];
      final verified = map['verified'];
      if (id is! String ||
          !_isUuid(id) ||
          title is! String ||
          title.isEmpty ||
          verified is! bool) {
        throw const ConnectedTherapyAdminFailure(accessDenied: false);
      }
      candidates.add(
        TherapyVerificationCandidate(id: id, title: title, verified: verified),
      );
    }
    return candidates;
  }

  List<TherapyAdminAuditEvent> _readEvents(Object? response) {
    final rows = _readList(response);
    final events = <TherapyAdminAuditEvent>[];
    for (final row in rows) {
      events.add(_readEvent(_readMap(row)));
    }
    return events;
  }

  TherapyAdminAuditEvent _readEvent(Map<Object?, Object?> map) {
    final id = map['id'];
    final occurredAt = map['occurred_at'];
    final kind = _readKind(map['event_kind']);
    final therapistId = _readOptionalTherapistId(map);
    final verified = _readNullableBool(map, 'verified');
    if (id is! int || occurredAt is! String) {
      throw const ConnectedTherapyAdminFailure(accessDenied: false);
    }
    final parsed = DateTime.tryParse(occurredAt);
    if (parsed == null) {
      throw const ConnectedTherapyAdminFailure(accessDenied: false);
    }
    return TherapyAdminAuditEvent(
      id: id.toString(),
      occurredAt: parsed,
      kind: kind,
      therapistId: therapistId,
      verified: verified,
    );
  }

  TherapyAdminAuditKind _readKind(Object? value) {
    return switch (value) {
      'booking_created' => TherapyAdminAuditKind.bookingCreated,
      'booking_cancelled' => TherapyAdminAuditKind.bookingCancelled,
      'therapist_verification_changed' =>
        TherapyAdminAuditKind.therapistVerificationChanged,
      _ => throw const ConnectedTherapyAdminFailure(accessDenied: false),
    };
  }

  String? _readOptionalTherapistId(Map<Object?, Object?> map) {
    if (!map.containsKey('therapist_id')) {
      throw const ConnectedTherapyAdminFailure(accessDenied: false);
    }
    final value = map['therapist_id'];
    if (value == null) {
      return null;
    }
    if (value is String && _isUuid(value)) {
      return value;
    }
    throw const ConnectedTherapyAdminFailure(accessDenied: false);
  }

  bool? _readNullableBool(Map<Object?, Object?> map, String key) {
    if (!map.containsKey(key)) {
      throw const ConnectedTherapyAdminFailure(accessDenied: false);
    }
    final value = map[key];
    if (value == null) {
      return null;
    }
    if (value is bool) {
      return value;
    }
    throw const ConnectedTherapyAdminFailure(accessDenied: false);
  }

  List<Object?> _readList(Object? value) {
    if (value case final List<Object?> list) {
      return list;
    }
    throw const ConnectedTherapyAdminFailure(accessDenied: false);
  }

  Map<Object?, Object?> _readMap(Object? value) {
    if (value case final Map<Object?, Object?> map) {
      return map;
    }
    throw const ConnectedTherapyAdminFailure(accessDenied: false);
  }

  bool _isUuid(String value) => _uuidPattern.hasMatch(value);
}
