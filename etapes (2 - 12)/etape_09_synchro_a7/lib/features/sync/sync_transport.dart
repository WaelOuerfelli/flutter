import '../../core/db/app_database.dart';

/// Erreur réseau : l'élément passe en « échec » et pourra être repris.
class TransportException implements Exception {
  const TransportException(this.message);
  final String message;
  @override
  String toString() => 'TransportException: $message';
}

/// Contrat d'envoi. `MockTransport` (dev) ou un transport réel (Lot 2).
abstract class SyncTransport {
  /// Envoie [item] à partir de `item.sentBytes` (reprise) et appelle
  /// [onProgress] avec le total d'octets envoyés. Lève [TransportException] si le réseau coupe.
  Future<void> send(SyncItem item, void Function(int sent) onProgress);
}
