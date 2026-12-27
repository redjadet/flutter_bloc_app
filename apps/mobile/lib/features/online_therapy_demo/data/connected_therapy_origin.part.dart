part of 'connected_therapy_api.dart';

class _ConnectedTherapyOrigin {
  new(Uri origin)
    : _origin =
          validated(origin) ??
          (throw ArgumentError('origin must be https or http loopback'));

  final Uri _origin;

  static Uri? validated(Uri? origin) {
    if (origin == null ||
        origin.host.isEmpty ||
        origin.userInfo.isNotEmpty ||
        origin.hasQuery ||
        origin.hasFragment ||
        (origin.path.isNotEmpty && origin.path != '/')) {
      return null;
    }
    const loopback = {'127.0.0.1', '::1', 'localhost'};
    final localHttp = origin.scheme == 'http' && loopback.contains(origin.host);
    if (origin.scheme != 'https' && !localHttp) {
      return null;
    }
    return Uri(
      scheme: origin.scheme,
      host: origin.host,
      port: origin.hasPort ? origin.port : null,
    );
  }

  Uri resolve(String path, Map<String, String>? query) {
    final parsed = Uri.tryParse(path);
    if (!path.startsWith('/') ||
        path.startsWith('//') ||
        path.contains(r'\') ||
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
      throw const ConnectedTherapyFailure(ConnectedTherapyApi._invalidInput);
    }
    var resolved = _origin.resolve(path);
    if (query != null && query.isNotEmpty) {
      resolved = resolved.replace(queryParameters: query);
    }
    if (!_sameOrigin(resolved)) {
      throw const ConnectedTherapyFailure(
        ConnectedTherapyApi._upstreamUnavailable,
      );
    }
    return resolved;
  }

  void ensureResponseOrigin(Response<Object?> response) {
    if (response.redirects.isNotEmpty ||
        response.isRedirect ||
        !_sameOrigin(response.realUri)) {
      throw ConnectedTherapyFailure(
        ConnectedTherapyApi._upstreamUnavailable,
        status: response.statusCode,
      );
    }
  }

  bool _sameOrigin(Uri uri) =>
      (uri.scheme == 'http' || uri.scheme == 'https') &&
      uri.host.isNotEmpty &&
      uri.origin == _origin.origin;
}
