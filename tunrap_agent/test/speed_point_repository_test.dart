import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tunrap_agent/core/db/app_database.dart';
import 'package:tunrap_agent/features/survey/speed_point_repository.dart';
import 'package:tunrap_agent/features/survey/survey_state.dart';

void main() {
  late AppDatabase db;
  late SpeedPointRepository repository;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await db.customSelect('SELECT 1').getSingle();
    await db
        .into(db.missions)
        .insert(
          MissionsCompanion.insert(
            id: 'mission-1',
            route: 'RN1',
            label: 'Test',
            fromPk: 0,
            toPk: 1000,
            startLat: 33,
            startLng: 10,
            endLat: 34,
            endLng: 11,
            totalSegments: 10,
            date: '2026-12-26',
          ),
        );
    repository = SpeedPointRepository(db);
  });

  tearDown(() => db.close());

  test('creates one UUID point and reuses it for later measurements', () async {
    final first = await repository.addMeasure(
      missionId: 'mission-1',
      segmentIndex: 2,
      speedKmh: 71,
    );
    final originalPoint = await (db.select(
      db.speedPoints,
    )..where((point) => point.id.equals(first.speedPointId))).getSingle();
    final originalMeasure = await (db.select(
      db.speedMeasures,
    )..where((measure) => measure.id.equals(first.measureId))).getSingle();

    expect(first.createdSpeedPoint, isTrue);
    expect(originalPoint.clientUuid, isNotEmpty);
    expect(originalMeasure.speedPointId, originalPoint.id);
    expect(originalMeasure.measuredAt, originalMeasure.createdAt);

    final second = await SpeedPointRepository(db)
        .addMeasure(missionId: 'mission-1', segmentIndex: 7, speedKmh: 82);
    final point = await (db.select(
      db.speedPoints,
    )..where((row) => row.id.equals(second.speedPointId))).getSingle();
    final measures = await (db.select(
      db.speedMeasures,
    )..where((row) => row.speedPointId.equals(point.id))).get();

    expect(second.createdSpeedPoint, isFalse);
    expect(point.id, originalPoint.id);
    expect(point.clientUuid, originalPoint.clientUuid);
    expect(measures.map((measure) => measure.segmentIndex), {2, 7});
  });

  test(
    'attaches only the closed lot and starts a fresh lot afterward',
    () async {
      final historicalId = await db
          .into(db.speedMeasures)
          .insert(
            SpeedMeasuresCompanion.insert(
              missionId: 'mission-1',
              segmentIndex: 1,
              speedKmh: 65,
              createdAt: DateTime.utc(2025),
            ),
          );
      final first = await repository.addMeasure(
        missionId: 'mission-1',
        segmentIndex: 1,
        speedKmh: 70,
      );
      final second = await repository.addMeasure(
        missionId: 'mission-1',
        segmentIndex: 3,
        speedKmh: 80,
      );

      expect(second.speedPointId, first.speedPointId);
      expect(
        await repository.closeLot(
          missionId: 'mission-1',
          speedPointId: first.speedPointId,
        ),
        2,
      );
      final next = await repository.addMeasure(
        missionId: 'mission-1',
        segmentIndex: 1,
        speedKmh: 75,
      );

      final rows = await db.select(db.speedMeasures).get();
      expect(next.speedPointId, isNot(first.speedPointId));
      expect(
        rows.singleWhere((measure) => measure.id == historicalId).speedPointId,
        isNull,
      );
      expect(
        rows.singleWhere((measure) => measure.id == historicalId).attached,
        isFalse,
      );
      expect(
        rows
            .where((measure) => measure.speedPointId == first.speedPointId)
            .every((measure) => measure.attached),
        isTrue,
      );
      expect(
        rows.singleWhere((measure) => measure.id == next.measureId).attached,
        isFalse,
      );
    },
  );

  test('stores only a fresh accurate GPS snapshot on the point', () async {
    final snapshot = SurveyGpsSnapshot(
      latitude: 33.25,
      longitude: 10.25,
      timestamp: DateTime.now(),
      accuracyMeters: 20,
      estimatedPk: 456,
    );
    final result = await repository.addMeasure(
      missionId: 'mission-1',
      segmentIndex: 4,
      speedKmh: 77,
      gpsSnapshot: snapshot,
    );
    final point = await (db.select(
      db.speedPoints,
    )..where((row) => row.id.equals(result.speedPointId))).getSingle();

    expect(result.usedGpsSnapshot, isTrue);
    expect((point.latitude, point.longitude, point.pk), (33.25, 10.25, 456));
  });

  test(
    'leaves GPS and PK null when snapshot is absent, stale, or inaccurate',
    () async {
      final snapshots = [
        null,
        SurveyGpsSnapshot(
          latitude: 33,
          longitude: 10,
          timestamp: DateTime.now().subtract(const Duration(seconds: 31)),
          accuracyMeters: 1,
          estimatedPk: 100,
        ),
        SurveyGpsSnapshot(
          latitude: 33,
          longitude: 10,
          timestamp: DateTime.now(),
          accuracyMeters: 20.1,
          estimatedPk: 100,
        ),
      ];

      for (final snapshot in snapshots) {
        final result = await repository.addMeasure(
          missionId: 'mission-1',
          segmentIndex: 0,
          speedKmh: 60,
          gpsSnapshot: snapshot,
        );
        final point = await (db.select(
          db.speedPoints,
        )..where((row) => row.id.equals(result.speedPointId))).getSingle();

        expect(result.usedGpsSnapshot, isFalse);
        expect(point.pk, isNull);
        expect(point.latitude, isNull);
        expect(point.longitude, isNull);
        await repository.closeLot(
          missionId: 'mission-1',
          speedPointId: result.speedPointId,
        );
      }
    },
  );

  test('associates a Survey only when it belongs to the mission', () async {
    final surveyId = await db
        .into(db.surveys)
        .insert(
          SurveysCompanion.insert(
            missionId: 'mission-1',
            startedAt: DateTime.now(),
          ),
        );
    final result = await repository.addMeasure(
      missionId: 'mission-1',
      segmentIndex: 0,
      speedKmh: 60,
      activeSurveyId: surveyId,
    );
    final point = await (db.select(
      db.speedPoints,
    )..where((row) => row.id.equals(result.speedPointId))).getSingle();
    expect(point.surveyId, surveyId);

    await db
        .into(db.missions)
        .insert(
          MissionsCompanion.insert(
            id: 'mission-2',
            route: 'RN2',
            label: 'Other',
            fromPk: 0,
            toPk: 1000,
            startLat: 33,
            startLng: 10,
            endLat: 34,
            endLng: 11,
            totalSegments: 10,
            date: '2026-12-26',
          ),
        );
    await expectLater(
      repository.addMeasure(
        missionId: 'mission-2',
        segmentIndex: 0,
        speedKmh: 60,
        activeSurveyId: surveyId,
      ),
      throwsA(isA<SpeedPointSurveyMismatchException>()),
    );
    expect(await db.select(db.speedPoints).get(), hasLength(1));
  });

  test(
    'rejects multiple open points instead of selecting one arbitrarily',
    () async {
      for (var index = 0; index < 2; index++) {
        final pointId = await db
            .into(db.speedPoints)
            .insert(SpeedPointsCompanion.insert(missionId: 'mission-1'));
        await db
            .into(db.speedMeasures)
            .insert(
              SpeedMeasuresCompanion.insert(
                missionId: 'mission-1',
                speedPointId: Value(pointId),
                segmentIndex: index,
                speedKmh: 60.0 + index,
                createdAt: DateTime.now(),
              ),
            );
      }

      await expectLater(
        repository.addMeasure(
          missionId: 'mission-1',
          segmentIndex: 0,
          speedKmh: 70,
        ),
        throwsA(isA<MultipleOpenSpeedPointsException>()),
      );
    },
  );

  test('serializes concurrent submissions into one point', () async {
    final results = await Future.wait([
      repository.addMeasure(
        missionId: 'mission-1',
        segmentIndex: 0,
        speedKmh: 70,
      ),
      SpeedPointRepository(db)
          .addMeasure(missionId: 'mission-1', segmentIndex: 0, speedKmh: 71),
    ]);

    expect(results.map((result) => result.speedPointId).toSet(), hasLength(1));
    expect(await db.select(db.speedPoints).get(), hasLength(1));
    expect(await db.select(db.speedMeasures).get(), hasLength(2));
  });

  test(
    'rolls back the new point if inserting its first measure fails',
    () async {
      await db.customStatement('''
      CREATE TRIGGER reject_speed_measure
      BEFORE INSERT ON speed_measures
      BEGIN
        SELECT RAISE(ABORT, 'simulated measure write failure');
      END
    ''');

      await expectLater(
        repository.addMeasure(
          missionId: 'mission-1',
          segmentIndex: 0,
          speedKmh: 70,
        ),
        throwsA(anything),
      );
      expect(await db.select(db.speedPoints).get(), isEmpty);
      expect(await db.select(db.speedMeasures).get(), isEmpty);
    },
  );
}
