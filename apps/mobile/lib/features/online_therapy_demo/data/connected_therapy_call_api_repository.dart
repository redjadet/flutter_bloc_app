import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_api.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/call_session.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/therapy_call_repository.dart';

final RegExp _uuid = RegExp(
  r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
);

/// Connects the simulated call flow to participant-bound server grants.
class ConnectedTherapyCallApiRepository implements TherapyCallRepository {
  new(this._api) : _boundUserId = _api.userId;

  final ConnectedTherapyApi _api;
  final String? _boundUserId;
  CallSession? _session;
  int _generation = 0;

  void _checkUser() {
    if (_boundUserId == null || _api.userId != _boundUserId) {
      _session = null;
      _generation++;
      throw const ConnectedTherapyFailure('not_authenticated');
    }
  }

  Future<Object?> _post(String path) async {
    _checkUser();
    try {
      final response = await _api.post(path, <String, Object?>{});
      _checkUser();
      return response;
    } on Object {
      _checkUser();
      rethrow;
    }
  }

  @override
  Future<CallSession> createSession({required String appointmentId}) async {
    _checkUser();
    if (!_uuid.hasMatch(appointmentId)) {
      throw const ConnectedTherapyFailure('invalid_input');
    }
    final generation = ++_generation;
    _session = null;
    final response = await _post('/appointments/$appointmentId/video-access');
    if (generation != _generation) {
      throw const ConnectedTherapyFailure('request_conflict');
    }
    if (response is! Map ||
        response['grantId'] is! String ||
        !_uuid.hasMatch(response['grantId'] as String) ||
        response['expiresAt'] is! String ||
        DateTime.tryParse(response['expiresAt'] as String) == null) {
      throw const ConnectedTherapyFailure('upstream_unavailable');
    }
    final id = response['grantId'] as String;
    final session = CallSession(
      id: id,
      appointmentId: appointmentId,
      roomId: '',
      provider: CallProvider.simulated,
      joinStatus: CallJoinStatus.preparing,
      expiresAt: DateTime.parse(response['expiresAt'] as String),
    );
    _session = session;
    return session;
  }

  @override
  Future<CallSession> join({required String callSessionId}) async {
    _checkUser();
    final session = _session;
    if (!_uuid.hasMatch(callSessionId) ||
        session == null ||
        session.id != callSessionId) {
      throw const ConnectedTherapyFailure('invalid_input');
    }
    final Object? response;
    try {
      response = await _post('/video-access/$callSessionId/validate');
    } on ConnectedTherapyFailure catch (failure) {
      if (failure.status == 401 ||
          failure.status == 403 ||
          failure.status == 404) {
        if (identical(_session, session)) _session = null;
      }
      rethrow;
    }
    if (!identical(_session, session)) {
      throw const ConnectedTherapyFailure('request_conflict');
    }
    if (response is! Map || response['valid'] != true) {
      _session = null;
      throw const ConnectedTherapyFailure('upstream_unavailable');
    }
    return CallSession(
      id: session.id,
      appointmentId: session.appointmentId,
      roomId: session.roomId,
      provider: CallProvider.simulated,
      joinStatus: CallJoinStatus.connected,
      expiresAt: session.expiresAt,
    );
  }
}
