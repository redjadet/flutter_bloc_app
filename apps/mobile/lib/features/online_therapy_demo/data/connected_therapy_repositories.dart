import 'package:flutter_bloc_app/features/online_therapy_demo/data/connected_therapy_api.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/domain.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/repositories.dart';

part 'connected_therapy_payload.part.dart';

class ConnectedTherapyTherapistRepository implements TherapistRepository {
  new(this._api) : _boundUserId = _api.userId;

  final ConnectedTherapyApi _api;
  final String? _boundUserId;

  @override
  Future<List<TherapistProfile>> listTherapists({
    String? query,
    String? specialty,
    String? language,
  }) async {
    _assertBoundIdentity(_boundUserId, _api.userId);
    final raw = await _api.get('/therapists');
    _assertBoundIdentity(_boundUserId, _api.userId);
    final q = query?.toLowerCase();
    final s = specialty?.toLowerCase();
    final l = language?.toLowerCase();
    return _asList(raw)
        .map(_therapistFrom)
        .where((therapist) {
          if (q != null &&
              q.isNotEmpty &&
              !therapist.title.toLowerCase().contains(q) &&
              !therapist.bio.toLowerCase().contains(q) &&
              !therapist.specialties.any(
                (item) => item.toLowerCase().contains(q),
              ) &&
              !therapist.languages.any(
                (item) => item.toLowerCase().contains(q),
              )) {
            return false;
          }
          if (s != null &&
              s.isNotEmpty &&
              !therapist.specialties.any((item) => item.toLowerCase() == s)) {
            return false;
          }
          if (l != null &&
              l.isNotEmpty &&
              !therapist.languages.any((item) => item.toLowerCase() == l)) {
            return false;
          }
          return true;
        })
        .toList(growable: false);
  }

  @override
  Future<TherapistProfile> getTherapist({required String therapistId}) async {
    final therapists = await listTherapists();
    for (final profile in therapists) {
      if (profile.id == therapistId) return profile;
    }
    throw const ConnectedTherapyFailure('malformed_response');
  }

  @override
  Future<List<AvailabilitySlot>> listAvailability({
    required String therapistId,
    required DateTime date,
  }) async {
    _assertBoundIdentity(_boundUserId, _api.userId);
    final raw = await _api.get(
      '/therapists/${Uri.encodeComponent(therapistId)}/availability',
      query: {'date': _utcDateLabel(date)},
    );
    _assertBoundIdentity(_boundUserId, _api.userId);
    return _asList(raw)
        .map((item) => _slotFrom(item, therapistId))
        .toList(growable: false);
  }
}

class ConnectedTherapyAppointmentRepository implements AppointmentRepository {
  new(this._api, this.newRequestId) : _boundUserId = _api.userId;

  final ConnectedTherapyApi _api;
  final String Function() newRequestId;
  final String? _boundUserId;
  final Map<String, String> _requestIds = <String, String>{};
  final Map<String, Future<Appointment>> _inFlight =
      <String, Future<Appointment>>{};

  @override
  Future<Appointment> createAppointment({
    required String therapistId,
    required DateTime startAt,
    required DateTime endAt,
    String? slotId,
  }) {
    if (slotId == null || slotId.isEmpty) {
      return Future<Appointment>.error(
        const ConnectedTherapyFailure('missing_slot_id'),
      );
    }
    try {
      _assertBoundIdentity(_boundUserId, _api.userId);
    } on ConnectedTherapyFailure catch (failure) {
      return Future<Appointment>.error(failure);
    }
    final key = _bookingKey(slotId);
    final pending = _inFlight[key];
    if (pending != null) return pending;
    final future = _book(slotId, key);
    _inFlight[key] = future;
    return future.whenComplete(() {
      if (identical(_inFlight[key], future)) {
        final _ = _inFlight.remove(key);
      }
    });
  }

  Future<Appointment> _book(String slotId, String key) async {
    _assertBoundIdentity(_boundUserId, _api.userId);
    // Either the write or the receipt reload can fail after the server commits.
    final requestId = _requestIds.putIfAbsent(key, newRequestId);
    final Object? posted;
    try {
      posted = await _api.post('/appointments', <String, Object?>{
        'slotId': slotId,
      }, requestId: requestId);
    } on ConnectedTherapyFailure catch (failure) {
      if (failure.status == 409) _requestIds.remove(key);
      rethrow;
    }
    _assertBoundIdentity(_boundUserId, _api.userId);
    final id = _idFromResponse(posted);
    final appointment = await _reload(id);
    _requestIds.remove(key);
    _assertBoundIdentity(_boundUserId, _api.userId);
    return appointment;
  }

  @override
  Future<List<Appointment>> listAppointmentsForCurrentRole() async {
    _assertBoundIdentity(_boundUserId, _api.userId);
    final raw = await _api.get('/appointments');
    _assertBoundIdentity(_boundUserId, _api.userId);
    return _asList(raw).map(_appointmentFrom).toList(growable: false);
  }

  @override
  Future<Appointment> cancelAppointment({
    required String appointmentId,
    required String reason,
  }) async {
    _assertBoundIdentity(_boundUserId, _api.userId);
    final posted = await _api.post(
      '/appointments/${Uri.encodeComponent(appointmentId)}/cancel',
      <String, Object?>{'reason': reason},
    );
    _assertBoundIdentity(_boundUserId, _api.userId);
    if (_idFromResponse(posted) != appointmentId) {
      throw const ConnectedTherapyFailure('malformed_response');
    }
    final appointment = await _reload(appointmentId);
    _assertBoundIdentity(_boundUserId, _api.userId);
    return appointment;
  }

  Future<Appointment> _reload(String appointmentId) async {
    final appointments = await listAppointmentsForCurrentRole();
    for (final appointment in appointments) {
      if (appointment.id == appointmentId) return appointment;
    }
    throw const ConnectedTherapyFailure('malformed_response');
  }

  String _bookingKey(String slotId) => '${_boundUserId ?? ''}:$slotId';
}

void _assertBoundIdentity(String? bound, String? current) {
  if (bound == null || bound.isEmpty) {
    throw const ConnectedTherapyFailure('not_authenticated');
  }
  if (current != bound) {
    throw const ConnectedTherapyFailure('not_authenticated');
  }
}
