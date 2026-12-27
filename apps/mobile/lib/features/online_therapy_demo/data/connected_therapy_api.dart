import 'package:dio/dio.dart';
import 'package:flutter_bloc_app/features/online_therapy_demo/domain/therapy_role.dart';

class ConnectedTherapyFailure implements Exception {
  const ConnectedTherapyFailure(this.code, {this.status});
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
  ConnectedTherapyApi({
    required Dio dio,
    required Uri origin,
    required ({String userId, String accessToken})? Function() readSession,
  }) : _dio = dio,
       _origin = _requireOrigin(origin),
       _readSession = readSession {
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
  final Uri _origin;
  final ({String userId, String accessToken})? Function() _readSession;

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
    if (callerId == null)
      throw const ConnectedTherapyFailure(_notAuthenticated);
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
    final uri = _resolve(path, query);
    final session = _requireSession();
    final headers = <String, String>{};
    headers[_authorizationHeader] = <String>[
      _bearerScheme,
      session.accessToken,
    ].join(' ');
    headers[_acceptHeader] = 'application/json';
    if (body != null) headers[_contentTypeHeader] = 'application/json';
    if (requestId != null)
      headers[_idempotencyHeader] = _requireIdempotencyKey(requestId);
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
      _ensureResponseOrigin(response);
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
    } catch (_) {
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
    if (userId != snapshotUserId)
      throw const ConnectedTherapyFailure(_notAuthenticated);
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
    if (data is! Map) throw const ConnectedTherapyFailure(_upstreamUnavailable);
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

  Uri _resolve(String path, Map<String, String>? query) {
    final parsed = Uri.tryParse(path);
    if (!path.startsWith('/') ||
        path.startsWith('//') ||
        path.contains('\\') ||
        path.contains('?') ||
        path.contains('#') ||
        path.contains('://') ||
        parsed == null ||
        parsed.hasScheme ||
        parsed.hasAuthority ||
        parsed.hasQuery ||
        parsed.hasFragment ||
        parsed.pathSegments.contains('..') ||
        parsed.pathSegments.contains('.')) {
      throw const ConnectedTherapyFailure(_invalidInput);
    }
    var resolved = _origin.resolve(path);
    if (query != null && query.isNotEmpty)
      resolved = resolved.replace(queryParameters: query);
    if (!_sameOrigin(resolved))
      throw const ConnectedTherapyFailure(_upstreamUnavailable);
    return resolved;
  }

  void _ensureResponseOrigin(Response<Object?> response) {
    if (response.redirects.isNotEmpty ||
        response.isRedirect ||
        !_sameOrigin(response.realUri)) {
      throw ConnectedTherapyFailure(
        _upstreamUnavailable,
        status: response.statusCode,
      );
    }
  }

  bool _sameOrigin(Uri uri) =>
      (uri.scheme == 'http' || uri.scheme == 'https') &&
      uri.host.isNotEmpty &&
      uri.origin == _origin.origin;

  ConnectedTherapyFailure _sanitize(DioException error) {
    final status = error.response?.statusCode;
    if (error.type == DioExceptionType.badResponse)
      return _failureFromStatus(status, error.response?.data);
    return ConnectedTherapyFailure(_upstreamUnavailable, status: status);
  }

  ConnectedTherapyFailure _failureFromStatus(int? status, Object? data) {
    final bodyCode = _safeCode(data);
    if (bodyCode != null)
      return ConnectedTherapyFailure(bodyCode, status: status);
    if (status == 401)
      return ConnectedTherapyFailure(_notAuthenticated, status: status);
    return ConnectedTherapyFailure(_upstreamUnavailable, status: status);
  }

  String? _safeCode(Object? data) {
    if (data is! Map) return null;
    final code = data['code'];
    return code is String && _safeCodes.contains(code) ? code : null;
  }

  static Uri _requireOrigin(Uri origin) {
    final https = origin.scheme == 'https';
    final loopback = origin.scheme == 'http' && _isLoopback(origin.host);
    if ((!https && !loopback) ||
        origin.host.isEmpty ||
        origin.userInfo.isNotEmpty ||
        origin.hasQuery ||
        origin.hasFragment ||
        (origin.path.isNotEmpty && origin.path != '/')) {
      throw ArgumentError('origin must be https or http loopback');
    }
    return Uri(
      scheme: origin.scheme,
      host: origin.host,
      port: origin.hasPort ? origin.port : null,
    );
  }

  static bool _isLoopback(String host) {
    final normalized = host.toLowerCase();
    return normalized == 'localhost' ||
        normalized == '127.0.0.1' ||
        normalized == '::1';
  }

  static void _boundConnectTimeout(Dio dio) {
    final current = dio.options.connectTimeout;
    if (current == null || current > _connectTimeout)
      dio.options.connectTimeout = _connectTimeout;
  }
}
