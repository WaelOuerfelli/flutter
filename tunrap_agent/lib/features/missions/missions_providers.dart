import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/db/app_database.dart';
import '../../core/db/providers.dart';

/// Toutes les missions, en direct.
final missionsProvider = StreamProvider<List<Mission>>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.missions)..orderBy([(m) => OrderingTerm.asc(m.id)]))
      .watch();
});

/// Une mission par id, en direct.
final missionByIdProvider = StreamProvider.family<Mission, String>((ref, id) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.missions)..where((m) => m.id.equals(id))).watchSingle();
});

/// Nombre total d'anomalies enregistrées.
final anomaliesCountProvider = StreamProvider<int>((ref) {
  final db = ref.watch(databaseProvider);
  final c = db.anomalies.id.count();
  return (db.selectOnly(db.anomalies)..addColumns([c]))
      .map((r) => r.read(c) ?? 0)
      .watchSingle();
});
