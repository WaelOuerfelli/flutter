import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api/api_client.dart';
import '../../core/api/api_providers.dart';
import '../../core/db/app_database.dart';
import '../../core/db/providers.dart';
import '../../core/utils/pin_hash.dart';

enum LoginResult { ok, unknownBadge, wrongPin, remoteFailure }

class AuthRepository {
  AuthRepository(this._db, this._api);
  final AppDatabase _db;
  final ApiClient _api;

  /// Vérification 100 % locale (fonctionne sans réseau).
  Future<LoginResult> verify(String badge, String pin) async {
    final id = badge.trim().toUpperCase();
    final agent = await (_db.select(
      _db.agents,
    )..where((a) => a.badge.equals(id))).getSingleOrNull();
    if (agent == null) return LoginResult.unknownBadge;
    return hashPin(pin, agent.salt) == agent.pinHash
        ? LoginResult.ok
        : LoginResult.wrongPin;
  }

  Future<LoginResult> signIn(String employeeNumber, String pin) async {
    try {
      final response = await _api.postJson(
        '/api/v1/auth/agent-login',
        authenticated: false,
        body: {'employee_number': employeeNumber.trim(), 'pin': pin},
      );
      final tokens = ApiClient.objectMap(response, 'agent login response');
      await _api.saveTokens(
        accessToken: ApiClient.requiredString(tokens, 'access_token'),
        refreshToken: ApiClient.requiredString(tokens, 'refresh_token'),
      );
      await _api.getJson('/api/v1/auth/me');
      return LoginResult.ok;
    } on SocketException {
      return verify(employeeNumber, pin);
    } on TimeoutException {
      return verify(employeeNumber, pin);
    } on http.ClientException {
      return verify(employeeNumber, pin);
    } on ApiException catch (error) {
      if (error.statusCode == 401) return LoginResult.wrongPin;
      return LoginResult.remoteFailure;
    } on FormatException {
      return LoginResult.remoteFailure;
    }
  }

  Future<void> signOut() => _api.logout();
}

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) =>
      AuthRepository(ref.watch(databaseProvider), ref.watch(apiClientProvider)),
);
