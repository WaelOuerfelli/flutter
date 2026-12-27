import 'package:drift/drift.dart' show BooleanExpressionOperators;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/app_database.dart';
import '../../core/db/providers.dart';
import 'speed_point_repository.dart';

/// Lots ayant au moins une mesure encore non attachée.
final openSpeedPointsProvider = StreamProvider.family<List<SpeedPoint>, String>(
  (ref, missionId) {
    final db = ref.watch(databaseProvider);
    return SpeedPointRepository(db).watchOpenPoints(missionId);
  },
);

/// Mesures d'un seul lot radar, sans regroupement par segment.
final speedPointMeasuresProvider =
    StreamProvider.family<
      List<SpeedMeasure>,
      ({String missionId, int speedPointId})
    >((ref, key) {
      final db = ref.watch(databaseProvider);
      return (db.select(db.speedMeasures)..where(
            (measure) =>
                measure.missionId.equals(key.missionId) &
                measure.speedPointId.equals(key.speedPointId),
          ))
          .watch();
    });

/// Mesures non encore rattachées du segment courant (lot en cours de saisie).
final segmentSpeedsProvider =
    StreamProvider.family<
      List<SpeedMeasure>,
      ({String missionId, int segment})
    >((ref, key) {
      final db = ref.watch(databaseProvider);
      return (db.select(db.speedMeasures)..where(
            (s) =>
                s.missionId.equals(key.missionId) &
                s.segmentIndex.equals(key.segment) &
                s.attached.equals(false),
          ))
          .watch();
    });

/// Toutes les mesures d'une mission (résumé affiché dans A4).
final missionSpeedsProvider = StreamProvider.family<List<SpeedMeasure>, String>(
  (ref, missionId) {
    final db = ref.watch(databaseProvider);
    return (db.select(
      db.speedMeasures,
    )..where((s) => s.missionId.equals(missionId))).watch();
  },
);
