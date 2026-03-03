class ApiConfig {
  static const String _rawBaseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'http://127.0.0.1:8000',
  );

  /// Base HTTP origin, without `/api/v1`.
  static String get httpBaseUrl {
    var v = _rawBaseUrl.trim();
    if (v.endsWith('/')) v = v.substring(0, v.length - 1);
    if (v.endsWith('/api/v1')) v = v.substring(0, v.length - '/api/v1'.length);
    return v;
  }

  /// REST API base URL (`.../api/v1`).
  static String get apiBaseUrl => '${httpBaseUrl}/api/v1';

  static Uri apiUri(
    String path, {
    Map<String, String>? queryParameters,
  }) {
    final base = Uri.parse(apiBaseUrl);
    return base.replace(
      path: _joinPaths(base.path, path),
      queryParameters: queryParameters,
    );
  }

  static Uri wsUri(
    String path, {
    Map<String, String>? queryParameters,
  }) {
    final base = Uri.parse(httpBaseUrl);
    final wsScheme = base.scheme == 'https' ? 'wss' : 'ws';
    return base.replace(
      scheme: wsScheme,
      path: _joinPaths(base.path, path),
      queryParameters: queryParameters,
    );
  }

  static String _joinPaths(String a, String b) {
    final left = a.endsWith('/') ? a.substring(0, a.length - 1) : a;
    final right = b.startsWith('/') ? b.substring(1) : b;
    if (left.isEmpty) return '/$right';
    if (right.isEmpty) return left;
    return '$left/$right';
  }
}