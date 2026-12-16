import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

const kSessionKey = 'agent_badge';
const _storage = FlutterSecureStorage();

/// Valeur lue au démarrage (override dans main.dart).
final initialBadgeProvider = Provider<String?>((ref) => null);

/// État = matricule de l'agent connecté, ou null.
class SessionNotifier extends Notifier<String?> {
  @override
  String? build() => ref.read(initialBadgeProvider);

  Future<void> signIn(String badge) async {
    await _storage.write(key: kSessionKey, value: badge);
    state = badge;
  }

  Future<void> signOut() async {
    await _storage.delete(key: kSessionKey);
    state = null;
  }
}

final sessionProvider =
    NotifierProvider<SessionNotifier, String?>(SessionNotifier.new);
