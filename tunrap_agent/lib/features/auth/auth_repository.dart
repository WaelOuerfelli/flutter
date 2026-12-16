import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/db/app_database.dart';
import '../../core/db/providers.dart';
import '../../core/utils/pin_hash.dart';

enum LoginResult { ok, unknownBadge, wrongPin }

class AuthRepository {
  AuthRepository(this._db);
  final AppDatabase _db;

  /// Vérification 100 % locale (fonctionne sans réseau).
  Future<LoginResult> verify(String badge, String pin) async {
    final id = badge.trim().toUpperCase();
    final agent = await (_db.select(_db.agents)
          ..where((a) => a.badge.equals(id)))
        .getSingleOrNull();
    if (agent == null) return LoginResult.unknownBadge;
    return hashPin(pin, agent.salt) == agent.pinHash
        ? LoginResult.ok
        : LoginResult.wrongPin;
  }
}

final authRepositoryProvider =
    Provider<AuthRepository>((ref) => AuthRepository(ref.watch(databaseProvider)));
