part of 'connected_therapy_repositories.dart';

TherapistProfile _therapistFrom(Object? raw) {
  final map = _asMap(raw);
  return TherapistProfile(
    id: _nonEmpty(map, 'id'),
    userId: _nonEmpty(map, 'user_id'),
    title: _text(map, 'title'),
    specialties: _stringList(map['specialties']),
    languages: _stringList(map['languages']),
    bio: _text(map, 'bio'),
    rating: _number(map['rating']),
    isVerified: _flag(map, 'is_verified'),
  );
}

AvailabilitySlot _slotFrom(Object? raw, String therapistId) {
  final map = _asMap(raw);
  return AvailabilitySlot(
    id: _nonEmpty(map, 'slot_id'),
    therapistId: therapistId,
    startAt: _localInstant(map['starts_at']),
    endAt: _localInstant(map['ends_at']),
    status: AvailabilitySlotStatus.available,
  );
}

Appointment _appointmentFrom(Object? raw) {
  final map = _asMap(raw);
  final cancelledAt = map['cancelled_at'];
  if (cancelledAt != null && cancelledAt is! String) {
    throw const ConnectedTherapyFailure('malformed_response');
  }
  final reason = map['cancel_reason'];
  if (reason != null && reason is! String) {
    throw const ConnectedTherapyFailure('malformed_response');
  }
  return Appointment(
    id: _nonEmpty(map, 'appointment_id'),
    therapistId: _nonEmpty(map, 'therapist_id'),
    clientId: _nonEmpty(map, 'client_id'),
    startAt: _localInstant(map['starts_at']),
    endAt: _localInstant(map['ends_at']),
    status: cancelledAt == null
        ? AppointmentStatus.confirmed
        : AppointmentStatus.cancelled,
    createdAt: _localInstant(map['created_at']),
    cancelReason: reason as String?,
  );
}

String _idFromResponse(Object? raw) => _nonEmpty(_asMap(raw), 'id');

Map<String, Object?> _asMap(Object? value) {
  if (value is! Map) throw const ConnectedTherapyFailure('malformed_response');
  final out = <String, Object?>{};
  for (final entry in value.entries) {
    final key = entry.key;
    if (key is! String) {
      throw const ConnectedTherapyFailure('malformed_response');
    }
    out[key] = entry.value;
  }
  return out;
}

List<Object?> _asList(Object? value) {
  if (value is! List) throw const ConnectedTherapyFailure('malformed_response');
  return List<Object?>.from(value);
}

String _nonEmpty(Map<String, Object?> map, String key) {
  final value = map[key];
  if (value is! String || value.isEmpty) {
    throw const ConnectedTherapyFailure('malformed_response');
  }
  return value;
}

String _text(Map<String, Object?> map, String key) {
  final value = map[key];
  if (value is! String) {
    throw const ConnectedTherapyFailure('malformed_response');
  }
  return value;
}

List<String> _stringList(Object? value) {
  if (value is! List) throw const ConnectedTherapyFailure('malformed_response');
  final out = <String>[];
  for (final item in value) {
    if (item is! String) {
      throw const ConnectedTherapyFailure('malformed_response');
    }
    out.add(item);
  }
  return List<String>.unmodifiable(out);
}

double _number(Object? value) {
  if (value is num) return value.toDouble();
  throw const ConnectedTherapyFailure('malformed_response');
}

bool _flag(Map<String, Object?> map, String key) {
  final value = map[key];
  if (value is bool) return value;
  throw const ConnectedTherapyFailure('malformed_response');
}

DateTime _localInstant(Object? value) {
  if (value is! String || value.isEmpty) {
    throw const ConnectedTherapyFailure('malformed_response');
  }
  final parsed = DateTime.tryParse(value);
  if (parsed == null) throw const ConnectedTherapyFailure('malformed_response');
  return parsed.toLocal();
}

String _utcDateLabel(DateTime date) {
  final utc = date.toUtc();
  final month = utc.month.toString().padLeft(2, '0');
  final day = utc.day.toString().padLeft(2, '0');
  return '${utc.year.toString().padLeft(4, '0')}-$month-$day';
}
