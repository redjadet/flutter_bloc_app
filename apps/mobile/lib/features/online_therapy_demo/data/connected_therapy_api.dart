import 'package:dio/dio.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/therapy_role.dart';
import 'package:meta/meta.dart';

part 'connected_therapy_origin.part.dart';

@immutable
class ConnectedTherapyFailure implements Exception {
  const new(this.code, {this.status});
  final String code;
  final int? status;
  @override
  String toString() => status == null
      ? 'ConnectedTherapyFailure($code)'
      : 'ConnectedTherapyFailure($code, status: $status)';
  @override
  bool operator ==(Object other) =>
      other is ConnectedTherapyFailure &&
      other.code == code &&
      other.status == status;
  @override
  int get hashCode => Object.hash(code, status);
}

class ConnectedTherapyApi {
  new({required this._dio, required Uri origin, required this._readSession})
    : _origin = _ConnectedTherapyOrigin(origin) {
    _boundConnectTimeout(_dio);
  }

  static const _connectTimeout = Duration(seconds: 10);
  static const _sendTimeout = Duration(seconds: 10);
  static const _receiveTimeout = Duration(seconds: 15);
  static const _bearerScheme = 'Bearer';
  static const _authorizationHeader = 'Authorization';
  static const _acceptHeader = 'Accept';
  static const _contentTypeHeader = 'Content-Type';
  static const _idempotencyHeader = 'Idempotency-Key';
  static const _notAuthenticated = 'not_authenticated';
  static const _upstreamUnavailable = 'upstream_unavailable';
  static const _invalidInput = 'invalid_input';
  static const _safeCodes = <String>{
    _notAuthenticated,
    'not_authorized',
    'appointment_not_found',
    'slot_unavailable',
    'request_conflict',
    _invalidInput,
    'invalid_reason',
    _upstreamUnavailable,
  };

  final Dio _dio;
  final _ConnectedTherapyOrigin _origin;
  final ({String userId, String accessToken})? Function() _readSession;

  /// Empty, invalid, or malformed environment values become null.
  static Uri? validatedOrigin(String raw) =>
      _ConnectedTherapyOrigin.validated(Uri.tryParse(raw.trim()));

  String? get userId {
    final id = _readSession()?.userId;
    return (id == null || id.isEmpty) ? null : id;
  }

  Future<Object?> get(String path, {Map<String, String>? query}) =>
      _send('GET', path, query: query);

  Future<Object?> post(
    String path,
    Map<String, Object?> body, {
    String? requestId,
  }) => _send('POST', path, body: body, requestId: requestId);

  Future<TherapyRole> currentRole() async {
    final callerId = userId;
    if (callerId == null) {
      throw const ConnectedTherapyFailure(_notAuthenticated);
    }
    final data = await get('/me');
    _ensureSameUser(callerId);
    return _parseRole(data, callerId);
  }

  Future<Object?> _send(
    String method,
    String path, {
    Map<String, String>? query,
    Map<String, Object?>? body,
    String? requestId,
  }) async {
    final uri = _origin.resolve(path, query);
    final session = _requireSession();
    final headers = <String, String>{
      _authorizationHeader: <String>[
        _bearerScheme,
        session.accessToken,
      ].join(' '),
      _acceptHeader: 'application/json',
      if (body != null) _contentTypeHeader: 'application/json',
      if (requestId != null)
        _idempotencyHeader: _requireIdempotencyKey(requestId),
    };
    try {
      final response = await _dio.requestUri<Object?>(
        uri,
        data: body,
        options: Options(
          method: method,
          headers: headers,
          followRedirects: false,
          maxRedirects: 0,
          sendTimeout: _sendTimeout,
          receiveTimeout: _receiveTimeout,
          responseType: ResponseType.json,
          validateStatus: (status) =>
              status != null && status >= 200 && status < 300,
        ),
      );
      _ensureSameUser(session.userId);
      _origin.ensureResponseOrigin(response);
      final status = response.statusCode;
      if (status == null || status < 200 || status >= 300) {
        throw _failureFromStatus(status, response.data);
      }
      return response.data;
    } on ConnectedTherapyFailure {
      _ensureSameUser(session.userId);
      rethrow;
    } on DioException catch (error) {
      _ensureSameUser(session.userId);
      throw _sanitize(error);
    } on Object {
      _ensureSameUser(session.userId);
      throw const ConnectedTherapyFailure(_upstreamUnavailable);
    }
  }

  ({String userId, String accessToken}) _requireSession() {
    final session = _readSession();
    if (session == null ||
        session.userId.isEmpty ||
        session.accessToken.isEmpty) {
      throw const ConnectedTherapyFailure(_notAuthenticated);
    }
    return session;
  }

  void _ensureSameUser(String snapshotUserId) {
    if (userId != snapshotUserId) {
      throw const ConnectedTherapyFailure(_notAuthenticated);
    }
  }

  String _requireIdempotencyKey(String requestId) {
    if (requestId.isEmpty ||
        requestId.contains('\r') ||
        requestId.contains('\n')) {
      throw const ConnectedTherapyFailure(_invalidInput);
    }
    return requestId;
  }

  TherapyRole _parseRole(Object? data, String callerId) {
    if (data is! Map) {
      throw const ConnectedTherapyFailure(_upstreamUnavailable);
    }
    final id = data['id'];
    if (id is! String || id != callerId) {
      throw const ConnectedTherapyFailure(_notAuthenticated);
    }
    return switch (data['role']) {
      'client' => TherapyRole.client,
      'therapist' => TherapyRole.therapist,
      'admin' => TherapyRole.admin,
      _ => throw const ConnectedTherapyFailure(_upstreamUnavailable),
    };
  }

  ConnectedTherapyFailure _sanitize(DioException error) {
    final status = error.response?.statusCode;
    if (error.type == DioExceptionType.badResponse) {
      return _failureFromStatus(status, error.response?.data);
    }
    return ConnectedTherapyFailure(_upstreamUnavailable, status: status);
  }

  ConnectedTherapyFailure _failureFromStatus(int? status, Object? data) {
    final fallback = status == 401 ? _notAuthenticated : _upstreamUnavailable;
    return ConnectedTherapyFailure(_safeCode(data) ?? fallback, status: status);
  }

  String? _safeCode(Object? data) {
    if (data is! Map) {
      return null;
    }
    final code = data['code'];
    return code is String && _safeCodes.contains(code) ? code : null;
  }

  static void _boundConnectTimeout(Dio dio) {
    final current = dio.options.connectTimeout;
    if (current == null || current > _connectTimeout) {
      dio.options.connectTimeout = _connectTimeout;
    }
  }
}
