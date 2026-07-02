/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

/// HTTP client for the Core API. Uses a single [HttpClient] and manual cookie persisting
/// to SharedPreferences to ensure that auth cookies (access + refresh) persist across restarts.
class ApiClient {
  ApiClient._() {
    _native = _createHttpClient();
    _loadCookiesFromPrefs();
  }

  static final ApiClient _instance = ApiClient._();

  factory ApiClient() => _instance;

  late HttpClient _native;
  final Map<String, Cookie> _cookies = {};
  bool _cookiesLoaded = false;

  static HttpClient _createHttpClient() {
    final c = HttpClient();
    // Dev convenience for local HTTPS / self-signed certs — tighten for production.
    c.badCertificateCallback = (cert, host, port) => true;
    return c;
  }

  Uri _resolve(String path) {
    final base = AppConstants.apiBaseUrl.replaceAll(RegExp(r'/$'), '');
    final p = path.startsWith('/') ? path : '/$path';
    return Uri.parse('$base$p');
  }

  Future<void> _loadCookiesFromPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString('agromind_cookies');
      if (saved != null) {
        final Map<String, dynamic> decoded = jsonDecode(saved);
        decoded.forEach((k, v) {
          try {
            _cookies[k] = Cookie.fromSetCookieValue(v.toString());
          } catch (_) {}
        });
      }
    } catch (_) {}
  }

  Future<void> _saveCookiesToPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final map = _cookies.map((k, v) => MapEntry(k, v.toString()));
      await prefs.setString('agromind_cookies', jsonEncode(map));
    } catch (_) {}
  }

  Future<void> _ensureCookiesLoaded() async {
    if (!_cookiesLoaded) {
      await _loadCookiesFromPrefs();
      _cookiesLoaded = true;
    }
  }

  void _updateCookies(List<String>? setCookies) {
    if (setCookies != null) {
      bool changed = false;
      for (final header in setCookies) {
        try {
          final cookie = Cookie.fromSetCookieValue(header);
          if (cookie.value.isEmpty ||
              (cookie.expires != null && cookie.expires!.isBefore(DateTime.now()))) {
            if (_cookies.containsKey(cookie.name)) {
              _cookies.remove(cookie.name);
              changed = true;
            }
          } else {
            _cookies[cookie.name] = cookie;
            changed = true;
          }
        } catch (_) {}
      }
      if (changed) {
        _saveCookiesToPrefs();
      }
    }
  }

  void _applyCookies(HttpClientRequest req) {
    if (_cookies.isNotEmpty) {
      final cookieHeader = _cookies.values
          .map((c) => '${c.name}=${c.value}')
          .join('; ');
      req.headers.set(HttpHeaders.cookieHeader, cookieHeader);
    }
  }

  /// Clears persisted cookies by replacing the underlying [HttpClient] and clearing preferences.
  void clearAuthToken() {
    _native.close(force: true);
    _native = _createHttpClient();
    _cookies.clear();
    SharedPreferences.getInstance().then((prefs) {
      prefs.remove('agromind_cookies');
    }).catchError((_) {});
  }

  dynamic _decodeBody(String body) {
    if (body.isEmpty) return <String, dynamic>{};
    final decoded = jsonDecode(body);
    if (decoded is Map<String, dynamic>) {
      if (decoded['success'] == true && decoded.containsKey('data')) {
        return decoded['data'];
      }
      return decoded;
    }
    if (decoded is List) {
      return decoded;
    }
    return <String, dynamic>{'value': decoded};
  }

  Future<void> _throwIfError(HttpClientResponse response, String body) async {
    if (response.statusCode >= 400) {
      throw HttpException(
        'HTTP ${response.statusCode}: ${body.isNotEmpty ? body : response.reasonPhrase}',
      );
    }
  }

  Future<dynamic> _readJsonResponse(HttpClientResponse response) async {
    final text = await utf8.decodeStream(response);
    await _throwIfError(response, text);
    return _decodeBody(text);
  }

  bool _isPublicAuthPath(String path) {
    final p = path.toLowerCase();
    return p.contains('/api/auth/login') ||
        p.contains('/api/auth/register') ||
        p.contains('/api/auth/refresh') ||
        p.contains('/api/auth/forgot-password') ||
        p.contains('/api/auth/reset-password');
  }

  Future<dynamic> get(String path, {bool authorizeRetry = true}) async {
    await _ensureCookiesLoaded();
    final uri = _resolve(path);
    final req = await _native.getUrl(uri);
    req.headers.set(HttpHeaders.acceptHeader, 'application/json');
    _applyCookies(req);
    final res = await req.close();
    _updateCookies(res.headers[HttpHeaders.setCookieHeader]);
    final text = await utf8.decodeStream(res);
    if (res.statusCode == HttpStatus.unauthorized && authorizeRetry && !_isPublicAuthPath(path)) {
      try {
        await post('/api/auth/refresh', <String, dynamic>{}, authorizeRetry: false);
        return get(path, authorizeRetry: false);
      } catch (_) {
        rethrow;
      }
    }
    await _throwIfError(res, text);
    return _decodeBody(text);
  }

  Future<dynamic> post(String path, Object body, {bool authorizeRetry = true}) async {
    await _ensureCookiesLoaded();
    final uri = _resolve(path);
    final req = await _native.postUrl(uri);
    req.headers.set(HttpHeaders.contentTypeHeader, 'application/json');
    req.headers.set(HttpHeaders.acceptHeader, 'application/json');
    _applyCookies(req);
    req.add(utf8.encode(jsonEncode(body)));
    final res = await req.close();
    _updateCookies(res.headers[HttpHeaders.setCookieHeader]);
    final text = await utf8.decodeStream(res);
    if (res.statusCode == HttpStatus.unauthorized && authorizeRetry && !_isPublicAuthPath(path)) {
      try {
        await post('/api/auth/refresh', <String, dynamic>{}, authorizeRetry: false);
        return post(path, body, authorizeRetry: false);
      } catch (_) {
        rethrow;
      }
    }
    await _throwIfError(res, text);
    return _decodeBody(text);
  }

  Future<dynamic> put(String path, Object body) async {
    await _ensureCookiesLoaded();
    final uri = _resolve(path);
    final req = await _native.openUrl('PUT', uri);
    req.headers.set(HttpHeaders.contentTypeHeader, 'application/json');
    req.headers.set(HttpHeaders.acceptHeader, 'application/json');
    _applyCookies(req);
    req.add(utf8.encode(jsonEncode(body)));
    final res = await req.close();
    _updateCookies(res.headers[HttpHeaders.setCookieHeader]);
    return _readJsonResponse(res);
  }

  Future<dynamic> delete(String path) async {
    await _ensureCookiesLoaded();
    final uri = _resolve(path);
    final req = await _native.deleteUrl(uri);
    req.headers.set(HttpHeaders.acceptHeader, 'application/json');
    _applyCookies(req);
    final res = await req.close();
    _updateCookies(res.headers[HttpHeaders.setCookieHeader]);
    return _readJsonResponse(res);
  }

  /// Multipart upload (e.g. crop-disease `image` field).
  Future<Map<String, dynamic>> uploadFile(
    String path,
    String filePath, {
    String fieldName = 'image',
    Map<String, String>? extraFields,
    bool authorizeRetry = true,
  }) async {
    await _ensureCookiesLoaded();
    final uri = _resolve(path);
    final file = File(filePath);
    if (!await file.exists()) {
      throw FileSystemException('Upload file not found', filePath);
    }

    final boundary = '----agromind-${DateTime.now().microsecondsSinceEpoch}';
    final builder = BytesBuilder();

    void writeString(String s) => builder.add(utf8.encode(s));

    extraFields?.forEach((k, v) {
      writeString('--$boundary\r\n'
          'Content-Disposition: form-data; name="$k"\r\n\r\n'
          '$v\r\n');
    });

    final bytes = await file.readAsBytes();
    final filename = file.uri.pathSegments.isNotEmpty ? file.uri.pathSegments.last : 'upload.jpg';
    final mimeType = _mimeTypeFromPath(filename);
    writeString('--$boundary\r\n'
        'Content-Disposition: form-data; name="$fieldName"; filename="${filename.replaceAll('"', '')}"\r\n'
        'Content-Type: $mimeType\r\n\r\n');
    builder.add(bytes);
    writeString('\r\n--$boundary--\r\n');

    final req = await _native.postUrl(uri);
    req.headers.set(HttpHeaders.contentTypeHeader, 'multipart/form-data; boundary=$boundary');
    req.headers.set(HttpHeaders.acceptHeader, 'application/json');
    _applyCookies(req);
    req.contentLength = builder.length;
    req.add(builder.toBytes());
    final res = await req.close();
    _updateCookies(res.headers[HttpHeaders.setCookieHeader]);
    final text = await utf8.decodeStream(res);
    if (res.statusCode == HttpStatus.unauthorized && authorizeRetry && !_isPublicAuthPath(path)) {
      try {
        await post('/api/auth/refresh', <String, dynamic>{}, authorizeRetry: false);
        return uploadFile(path, filePath, fieldName: fieldName, extraFields: extraFields, authorizeRetry: false);
      } catch (_) {
        rethrow;
      }
    }
    await _throwIfError(res, text);
    final decoded = _decodeBody(text);
    if (decoded is Map<String, dynamic>) return decoded;
    return <String, dynamic>{'data': decoded};
  }

  /// Returns the MIME type string for a given filename based on its extension.
  static String _mimeTypeFromPath(String filename) {
    final ext = filename.split('.').last.toLowerCase();
    switch (ext) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'webp':
        return 'image/webp';
      case 'gif':
        return 'image/gif';
      case 'bmp':
        return 'image/bmp';
      default:
        return 'image/jpeg'; // safe default for images
    }
  }
}
