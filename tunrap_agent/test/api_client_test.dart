import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tunrap_agent/core/api/api_client.dart';

void main() {
  test('refreshes once after 401 and uses the rotated token', () async {
    final tokenStore = _FakeTokenStore(
      accessToken: 'expired-access',
      refreshToken: 'refresh-1',
    );
    var secureCalls = 0;
    final client = ApiClient(
      tokenStore: tokenStore,
      baseUrl: 'https://api.example.test',
      client: MockClient((request) async {
        if (request.url.path == '/api/v1/auth/refresh') {
          expect(jsonDecode(request.body), {'refresh_token': 'refresh-1'});
          return http.Response(
            jsonEncode({
              'access_token': 'access-2',
              'refresh_token': 'refresh-2',
              'token_type': 'bearer',
              'expires_in': 900,
              'refresh_expires_in': 2592000,
            }),
            200,
            headers: {'content-type': 'application/json'},
          );
        }
        secureCalls++;
        if (secureCalls == 1) {
          expect(request.headers['authorization'], 'Bearer expired-access');
          return http.Response(
            jsonEncode({
              'code': 'token_expired',
              'message': 'Expired',
              'details': <String, Object?>{},
            }),
            401,
            headers: {'content-type': 'application/json'},
          );
        }
        expect(request.headers['authorization'], 'Bearer access-2');
        return http.Response('{"ok":true}', 200);
      }),
    );

    expect(await client.getJson('/api/v1/me/missions'), {'ok': true});
    expect(secureCalls, 2);
    expect(tokenStore.accessToken, 'access-2');
    expect(tokenStore.refreshToken, 'refresh-2');
  });

  test('does not send an Authorization header for public requests', () async {
    final client = ApiClient(
      tokenStore: _FakeTokenStore(
        accessToken: 'access',
        refreshToken: 'refresh',
      ),
      baseUrl: 'https://api.example.test',
      client: MockClient((request) async {
        expect(request.headers.containsKey('authorization'), isFalse);
        return http.Response('{}', 200);
      }),
    );

    await client.postJson(
      '/api/v1/auth/agent-login',
      authenticated: false,
      body: {'employee_number': 'AG-0001', 'pin': '1234'},
    );
  });
}

class _FakeTokenStore implements ApiTokenStore {
  _FakeTokenStore({this.accessToken, this.refreshToken});

  String? accessToken;
  String? refreshToken;

  @override
  Future<String?> readAccessToken() async => accessToken;

  @override
  Future<String?> readRefreshToken() async => refreshToken;

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    this.accessToken = accessToken;
    this.refreshToken = refreshToken;
  }

  @override
  Future<void> clearTokens() async {
    accessToken = null;
    refreshToken = null;
  }
}
