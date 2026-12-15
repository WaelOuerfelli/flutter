import 'dart:math';
import '../../core/db/app_database.dart';
import 'sync_transport.dart';

/// Simule le réseau : envoi par morceaux, et une coupure possible (démo A7).
class MockTransport implements SyncTransport {
  MockTransport({this.chunkDelay = const Duration(milliseconds: 120)});
  final Duration chunkDelay;

  /// Fraction (0..1) à laquelle simuler UNE coupure. null = pas de coupure.
  static double? dropAt;

  @override
  Future<void> send(SyncItem item, void Function(int sent) onProgress) async {
    final chunk = max(1, item.totalBytes ~/ 20);
    var sent = item.sentBytes; // reprise là où on s'était arrêté
    while (sent < item.totalBytes) {
      await Future<void>.delayed(chunkDelay);
      sent = min(item.totalBytes, sent + chunk);
      onProgress(sent);
      final cut = dropAt;
      if (cut != null && sent / item.totalBytes >= cut) {
        dropAt = null; // une seule coupure
        throw const TransportException('Connexion perdue');
      }
    }
  }
}
