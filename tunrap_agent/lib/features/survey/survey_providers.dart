import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/db/providers.dart';

/// Nombre d'anomalies par type pour une mission : { 'fishtail': 3, ... }.
final anomalyCountsProvider =
    StreamProvider.family<Map<String, int>, String>((ref, missionId) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.anomalies)..where((a) => a.missionId.equals(missionId)))
      .watch()
      .map((rows) {
    final out = <String, int>{};
    for (final a in rows) {
      out[a.type] = (out[a.type] ?? 0) + 1;
    }
    return out;
  });
});
