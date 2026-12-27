import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

const apiBaseUrl = String.fromEnvironment(
  'TUNRAP_API_BASE_URL',
  defaultValue: 'http://localhost:8000',
);

abstract interface class ApiTokenStore {
  Future<String?> readAccessToken();
  Future<String?> readRefreshToken();
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  });
  Future<void> clearTokens();
}

class SecureApiTokenStore implements ApiTokenStore {
  SecureApiTokenStore([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  static const _accessKey = 'api_access_token';
  static const _refreshKey = 'api_refresh_token';
  final FlutterSecureStorage _storage;

  @override
  Future<String?> readAccessToken() => _storage.read(key: _accessKey);

  @override
  Future<String?> readRefreshToken() => _storage.read(key: _refreshKey);

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _storage.write(key: _accessKey, value: accessToken);
    await _storage.write(key: _refreshKey, value: refreshToken);
  }

  @override
  Future<void> clearTokens() async {
    await _storage.delete(key: _accessKey);
    await _storage.delete(key: _refreshKey);
  }
}

class ApiException implements Exception {
  const ApiException({
    required this.statusCode,
    required this.code,
    required this.message,
    this.details = const {},
    this.retryAfter,
  });

  final int statusCode;
  final String code;
  final String message;
  final Map<String, dynamic> details;
  final Duration? retryAfter;

  @override
  String toString() => 'ApiException($statusCode, $code): $message';
}

class ApiClient {
  ApiClient({
    required this._tokenStore,
    required this._client,
    String baseUrl = apiBaseUrl,
    this.timeout = const Duration(seconds: 30),
  }) : _baseUri = Uri.parse(baseUrl);

  final ApiTokenStore _tokenStore;
  final http.Client _client;
  final Uri _baseUri;
  final Duration timeout;
  Future<bool>? _refreshing;

  Uri _uri(String path) => _baseUri.resolve(path);

  Future<Object?> getJson(
    String path, {
    bool authenticated = true,
    Map<String, String>? queryParameters,
  }) {
    final uri = _uri(path).replace(queryParameters: queryParameters);
    return _jsonRequest(
      () => http.Request('GET', uri),
      authenticated: authenticated,
    );
  }

  Future<Object?> postJson(
    String path, {
    Object? body,
    bool authenticated = true,
  }) => _jsonRequest(() {
    final request = http.Request('POST', _uri(path));
    request.headers['Content-Type'] = 'application/json';
    if (body != null) request.body = jsonEncode(body);
    return request;
  }, authenticated: authenticated);

  Future<Object?> postMultipart({
    required String path,
    required String fileField,
    required String filePath,
    required String filename,
    required String contentType,
    required Map<String, String> fields,
    bool authenticated = true,
  }) async {
    final bytes = await File(filePath).readAsBytes();
    http.MultipartRequest createRequest() =>
        http.MultipartRequest('POST', _uri(path))
          ..fields.addAll(fields)
          ..files.add(
            http.MultipartFile.fromBytes(
              fileField,
              bytes,
              filename: filename,
              contentType: MediaType.parse(contentType),
            ),
          );

    var response = await _send(createRequest(), authenticated: authenticated);
    if (response.statusCode == 401 &&
        authenticated &&
        await _refreshAfter401()) {
      response = await _send(createRequest(), authenticated: true);
    }
    return _decodeResponse(response);
  }

  Future<void> logout() async {
    final refreshToken = await _tokenStore.readRefreshToken();
    try {
      if (refreshToken != null) {
        await postJson(
          '/api/v1/auth/logout',
          body: {'refresh_token': refreshToken},
          authenticated: false,
        );
      }
    } finally {
      await _tokenStore.clearTokens();
    }
  }

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) => _tokenStore.saveTokens(
    accessToken: accessToken,
    refreshToken: refreshToken,
  );

  Future<Object?> _jsonRequest(
    http.BaseRequest Function() createRequest, {
    required bool authenticated,
  }) async {
    var response = await _send(createRequest(), authenticated: authenticated);
    if (response.statusCode == 401 &&
        authenticated &&
        await _refreshAfter401()) {
      response = await _send(createRequest(), authenticated: true);
    }
    return _decodeResponse(response);
  }

  Future<bool> _refreshAfter401() async {
    final current = _refreshing;
    if (current != null) return current;

    final completer = Completer<bool>();
    _refreshing = completer.future;
    try {
      final refreshToken = await _tokenStore.readRefreshToken();
      if (refreshToken == null || refreshToken.isEmpty) {
        await _tokenStore.clearTokens();
        completer.complete(false);
      } else {
        final request = http.Request('POST', _uri('/api/v1/auth/refresh'))
          ..headers['Content-Type'] = 'application/json'
          ..body = jsonEncode({'refresh_token': refreshToken});
        final response = await _send(request, authenticated: false);
        if (response.statusCode == 200) {
          final decoded = _decodeResponse(response);
          final tokens = _objectMap(decoded, 'refresh response');
          await _tokenStore.saveTokens(
            accessToken: _requiredString(tokens, 'access_token'),
            refreshToken: _requiredString(tokens, 'refresh_token'),
          );
          completer.complete(true);
        } else if (response.statusCode == 401) {
          await _tokenStore.clearTokens();
          completer.complete(false);
        } else {
          _decodeResponse(response);
          completer.complete(false);
        }
      }
    } catch (error, stackTrace) {
      if (!completer.isCompleted) {
        completer.completeError(error, stackTrace);
      }
    } finally {
      _refreshing = null;
    }
    return completer.future;
  }

  Future<http.Response> _send(
    http.BaseRequest request, {
    required bool authenticated,
  }) async {
    request.headers.putIfAbsent('Accept', () => 'application/json');
    if (authenticated) {
      final accessToken = await _tokenStore.readAccessToken();
      if (accessToken != null && accessToken.isNotEmpty) {
        request.headers['Authorization'] = 'Bearer $accessToken';
      }
    }
    final streamed = await _client.send(request).timeout(timeout);
    return http.Response.fromStream(streamed).timeout(timeout);
  }

  Object? _decodeResponse(http.Response response) {
    final body = response.body;
    Object? decoded;
    if (body.isNotEmpty) {
      try {
        decoded = jsonDecode(body);
      } on FormatException {
        if (response.statusCode >= 200 && response.statusCode < 300) {
          throw const FormatException('API returned a non-JSON success body.');
        }
      }
    }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      final error = decoded is Map ? decoded : const <String, dynamic>{};
      final details = error['details'];
      throw ApiException(
        statusCode: response.statusCode,
        code: error['code'] is String ? error['code'] as String : 'http_error',
        message: error['message'] is String
            ? error['message'] as String
            : 'HTTP ${response.statusCode}',
        details: details is Map<String, dynamic> ? details : const {},
        retryAfter: _retryAfter(response.headers['retry-after']),
      );
    }
    return decoded;
  }

  Duration? _retryAfter(String? value) {
    final seconds = int.tryParse(value ?? '');
    return seconds == null ? null : Duration(seconds: seconds);
  }

  static Map<String, dynamic> objectMap(Object? value, String context) =>
      _objectMap(value, context);

  static String requiredString(Map<String, dynamic> map, String key) =>
      _requiredString(map, key);
}

Map<String, dynamic> _objectMap(Object? value, String context) {
  if (value is Map<String, dynamic>) return value;
  throw FormatException('Expected an object for $context.');
}

String _requiredString(Map<String, dynamic> map, String key) {
  final value = map[key];
  if (value is String && value.isNotEmpty) return value;
  throw FormatException('Missing or invalid "$key".');
}
