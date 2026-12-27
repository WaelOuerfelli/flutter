import 'dart:async';

import 'package:drift/drift.dart';

import '../../core/db/app_database.dart';
import 'survey_state.dart';

class MultipleOpenSpeedPointsException implements Exception {
  const MultipleOpenSpeedPointsException();
}

class SpeedPointMissionMismatchException implements Exception {
  const SpeedPointMissionMismatchException();
}

class SpeedPointSurveyMismatchException implements Exception {
  const SpeedPointSurveyMismatchException();
}

class SpeedPointInconsistentException implements Exception {
  const SpeedPointInconsistentException();
}

class SpeedPointNotOpenException implements Exception {
  const SpeedPointNotOpenException();
}

class SpeedMeasureWriteResult {
  const SpeedMeasureWriteResult({
    required this.speedPointId,
    required this.measureId,
    required this.createdSpeedPoint,
    required this.usedGpsSnapshot,
  });

  final int speedPointId;
  final int measureId;
  final bool createdSpeedPoint;
  final bool usedGpsSnapshot;
}

class SpeedPointRepository {
  const SpeedPointRepository(this._db);

  final AppDatabase _db;
  static final _mutexes = Expando<_AsyncMutex>('speed point repository mutex');

  _AsyncMutex get _mutex => _mutexes[_db] ??= _AsyncMutex();

  Stream<List<SpeedPoint>> watchOpenPoints(String missionId) {
    final query = _openPointsQuery(_db, missionId);
    return query.watch().map((rows) => _pointsFromRows(_db, rows, missionId));
  }

  Future<List<SpeedPoint>> getOpenPoints(String missionId) =>
      _getOpenPoints(_db, missionId);

  Future<SpeedMeasureWriteResult> addMeasure({
    required String missionId,
    required int segmentIndex,
    required double speedKmh,
    int? activeSurveyId,
    SurveyGpsSnapshot? gpsSnapshot,
  }) => _mutex.protect(() {
    return _db.transaction(() async {
      final openPoints = await _getOpenPoints(_db, missionId);
      if (openPoints.length > 1) throw const MultipleOpenSpeedPointsException();

      final recordedAt = DateTime.now();
      final snapshotUsable =
          openPoints.isEmpty &&
          gpsSnapshot != null &&
          gpsSnapshot.isUsableAt(recordedAt);
      final speedPointId = openPoints.isNotEmpty
          ? openPoints.single.id
          : await _db
                .into(_db.speedPoints)
                .insert(
                  SpeedPointsCompanion.insert(
                    missionId: missionId,
                    surveyId: Value(
                      await _validatedSurveyId(missionId, activeSurveyId),
                    ),
                    pk: Value(snapshotUsable ? gpsSnapshot.estimatedPk : null),
                    latitude: Value(
                      snapshotUsable ? gpsSnapshot.latitude : null,
                    ),
                    longitude: Value(
                      snapshotUsable ? gpsSnapshot.longitude : null,
                    ),
                  ),
                );

      final measureId = await _db
          .into(_db.speedMeasures)
          .insert(
            SpeedMeasuresCompanion.insert(
              missionId: missionId,
              speedPointId: Value(speedPointId),
              segmentIndex: segmentIndex,
              speedKmh: speedKmh,
              createdAt: recordedAt,
              measuredAt: Value(recordedAt),
            ),
          );
      return SpeedMeasureWriteResult(
        speedPointId: speedPointId,
        measureId: measureId,
        createdSpeedPoint: openPoints.isEmpty,
        usedGpsSnapshot: snapshotUsable,
      );
    });
  });

  Future<int> closeLot({
    required String missionId,
    required int speedPointId,
  }) => _mutex.protect(() {
    return _db.transaction(() async {
      final openPoints = await _getOpenPoints(_db, missionId);
      if (openPoints.length > 1) {
        throw const MultipleOpenSpeedPointsException();
      }
      if (openPoints.isEmpty || openPoints.single.id != speedPointId) {
        throw const SpeedPointNotOpenException();
      }

      final changed =
          await (_db.update(_db.speedMeasures)..where(
                (measure) =>
                    measure.missionId.equals(missionId) &
                    measure.speedPointId.equals(speedPointId) &
                    measure.attached.equals(false),
              ))
              .write(const SpeedMeasuresCompanion(attached: Value(true)));
      if (changed == 0) throw const SpeedPointNotOpenException();
      return changed;
    });
  });

  Future<int?> _validatedSurveyId(String missionId, int? surveyId) async {
    if (surveyId == null) return null;
    final survey = await (_db.select(
      _db.surveys,
    )..where((row) => row.id.equals(surveyId))).getSingleOrNull();
    if (survey == null || survey.missionId != missionId) {
      throw const SpeedPointSurveyMismatchException();
    }
    return survey.id;
  }

  Future<List<SpeedPoint>> _getOpenPoints(
    AppDatabase db,
    String missionId,
  ) async {
    final rows = await _openPointsQuery(db, missionId).get();
    final points = _pointsFromRows(db, rows, missionId);
    for (final point in points) {
      if (point.surveyId == null) continue;
      final survey = await (db.select(
        db.surveys,
      )..where((row) => row.id.equals(point.surveyId!))).getSingleOrNull();
      if (survey == null || survey.missionId != point.missionId) {
        throw const SpeedPointSurveyMismatchException();
      }
    }
    return points;
  }

  Selectable<QueryRow> _openPointsQuery(AppDatabase db, String missionId) =>
      db.customSelect(
        '''
    SELECT speed_points.*,
           speed_measures.id AS linked_measure_id,
           speed_measures.mission_id AS linked_mission_id,
           speed_measures.attached AS linked_attached
    FROM speed_points
    LEFT JOIN speed_measures
      ON speed_measures.speed_point_id = speed_points.id
    WHERE speed_points.mission_id = ? OR speed_measures.mission_id = ?
    ''',
        variables: [Variable<String>(missionId), Variable<String>(missionId)],
        readsFrom: {db.speedPoints, db.speedMeasures},
      );

  List<SpeedPoint> _pointsFromRows(
    AppDatabase db,
    List<QueryRow> rows,
    String missionId,
  ) {
    final openPoints = <int, SpeedPoint>{};
    final attachedStates = <int, Set<int>>{};
    for (final row in rows) {
      final point = db.speedPoints.map(row.data);
      final linkedMeasureId = row.data['linked_measure_id'] as int?;
      final linkedMissionId = row.data['linked_mission_id'] as String?;
      final linkedAttached = row.data['linked_attached'] as int?;
      if (linkedMeasureId != null && linkedMissionId != point.missionId) {
        throw const SpeedPointMissionMismatchException();
      }
      if (point.missionId == missionId &&
          linkedMeasureId != null &&
          linkedAttached == 0) {
        openPoints[point.id] = point;
      }
      if (linkedMeasureId != null) {
        attachedStates
            .putIfAbsent(point.id, () => <int>{})
            .add(linkedAttached!);
      }
    }
    for (final states in attachedStates.values) {
      if (states.length > 1) throw const SpeedPointInconsistentException();
    }
    return openPoints.values.toList(growable: false);
  }
}

class _AsyncMutex {
  Future<void> _tail = Future<void>.value();

  Future<T> protect<T>(Future<T> Function() action) {
    final result = Completer<T>();
    final release = Completer<void>();
    final previous = _tail;
    _tail = release.future;

    () async {
      await previous;
      try {
        result.complete(await action());
      } catch (error, stackTrace) {
        result.completeError(error, stackTrace);
      } finally {
        release.complete();
      }
    }();
    return result.future;
  }
}
