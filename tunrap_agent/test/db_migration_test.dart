import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart' as sqlite3;
import 'package:tunrap_agent/core/db/app_database.dart';

void main() {
  late Directory tempDirectory;

  setUp(() async {
    tempDirectory = await Directory.systemTemp.createTemp('tunrap-drift-v1-');
  });

  tearDown(() async {
    if (await tempDirectory.exists()) {
      await tempDirectory.delete(recursive: true);
    }
  });

  test(
    'migrates a populated v1 file to v3 without losing queue data',
    () async {
      final databaseFile = File(p.join(tempDirectory.path, 'fixture.sqlite'));
      final existingPhoto = p.join(tempDirectory.path, 'existing.jpg');
      await File(existingPhoto).writeAsBytes([0xFF, 0xD8, 0xFF]);
      final missingPhoto = p.join(tempDirectory.path, 'missing.jpg');
      expect(await File(missingPhoto).exists(), isFalse);
      final videoPath = p.join(tempDirectory.path, 'legacy-video.mp4');
      final firstAnomalyPhotos = jsonEncode([existingPhoto, missingPhoto]);
      final secondAnomalyPhotos = jsonEncode([existingPhoto]);

      _createV1Fixture(
        databaseFile,
        firstAnomalyPhotos: firstAnomalyPhotos,
        secondAnomalyPhotos: secondAnomalyPhotos,
        proofPhotoPath: existingPhoto,
        videoPath: videoPath,
      );

      final db = _openV3(databaseFile);
      await db.customSelect('SELECT 1').getSingle();

      expect(db.schemaVersion, 3);
      expect(
        (await db.customSelect('PRAGMA foreign_keys').getSingle()).read<int>(
          'foreign_keys',
        ),
        1,
      );
      expect((await db.select(db.missions).get()).map((m) => m.id).toSet(), {
        'm-rn1',
        'm-rn19',
        'm-rl941',
      });
      expect((await db.select(db.agents).get()).single.badge, 'AG-1');
      expect(
        (await db.select(db.missions).get()).every((m) => m.serverId == null),
        isTrue,
      );

      final anomalies = await db.select(db.anomalies).get();
      final detections = await db.select(db.detections).get();
      final speeds = await db.select(db.speedMeasures).get();
      final gps = await db.select(db.gpsPoints).get();
      final syncItems = await db.select(db.syncItems).get();
      final proofs = await db.select(db.workProofs).get();

      expect(anomalies.map((a) => a.id).toSet(), {41, 42});
      expect(anomalies.map((a) => a.photosJson).toSet(), {
        firstAnomalyPhotos,
        secondAnomalyPhotos,
      });
      expect(anomalies.map((a) => a.clientUuid).toSet().length, 2);
      expect(anomalies.every((a) => a.clientUuid != null), isTrue);
      expect(anomalies.every((a) => a.surveyId == null), isTrue);
      expect(detections.map((d) => d.id).toSet(), {51});
      expect(detections.single.clientUuid, isNotNull);
      expect(detections.single.surveyId, isNull);
      expect(detections.single.bboxJson, isNull);
      expect(speeds.map((s) => s.id).toSet(), {61});
      expect(speeds.single.speedKmh, 82.5);
      expect(speeds.single.attached, isTrue);
      expect(speeds.single.speedPointId, isNull);
      expect(speeds.single.measuredAt, isNull);
      expect(gps.map((g) => g.id).toSet(), {71});
      expect(gps.single.lat, 33.1);
      expect(gps.single.lng, 10.1);
      expect(gps.single.surveyId, isNull);
      expect(syncItems.map((item) => (item.id, item.missionId)).toSet(), {
        (81, 'm-rn1'),
        (82, 'w-demo-proof'),
        (83, 'm-rn1'),
        (84, 'orphan-mission'),
        (85, 'm-rn1'),
        (86, 'm-rn1'),
        (87, 'm-rn1'),
      });
      expect(
        syncItems.every((item) => item.sourceSnapshotJson == null),
        isTrue,
      );
      expect(
        syncItems.singleWhere((item) => item.id == 81).missionLocalId,
        'm-rn1',
      );
      expect(
        syncItems.singleWhere((item) => item.id == 82).workProofLocalId,
        'w-demo-proof',
      );
      expect(
        syncItems.singleWhere((item) => item.id == 83).missionLocalId,
        'm-rn1',
      );
      expect(
        syncItems.singleWhere((item) => item.id == 86).missionLocalId,
        'm-rn1',
      );
      expect(
        syncItems.singleWhere((item) => item.id == 87).missionLocalId,
        'm-rn1',
      );
      expect(
        syncItems.singleWhere((item) => item.id == 84).missionLocalId,
        isNull,
      );
      expect(
        syncItems.singleWhere((item) => item.id == 84).workProofLocalId,
        isNull,
      );
      expect(
        syncItems.singleWhere((item) => item.id == 85).missionLocalId,
        isNull,
      );
      expect(
        syncItems.singleWhere((item) => item.id == 85).workProofLocalId,
        isNull,
      );
      expect(
        syncItems.singleWhere((item) => item.id == 83).filePath,
        videoPath,
      );
      expect(syncItems.singleWhere((item) => item.id == 83).missionId, 'm-rn1');
      final preparedProof = proofs.singleWhere(
        (proof) => proof.id == 'w-demo-proof',
      );
      final unpreparedProof = proofs.singleWhere(
        (proof) => proof.id == 'w-unprepared',
      );
      final submittedProof = proofs.singleWhere(
        (proof) => proof.id == 'w-submitted',
      );
      expect(preparedProof.requiredJson, '["before","after"]');
      expect(preparedProof.checklistJson, '["after"]');
      expect(preparedProof.afterPhotoPath, existingPhoto);
      expect(preparedProof.status, 'ready');
      expect(preparedProof.clientProofUuid, isNotNull);
      final proofClientUuid = preparedProof.clientProofUuid;
      expect(unpreparedProof.status, 'toVerify');
      expect(unpreparedProof.afterPhotoPath, isNull);
      expect(unpreparedProof.clientProofUuid, isNull);
      expect(submittedProof.status, 'sent');
      expect(submittedProof.clientProofUuid, isNotNull);
      final submittedProofClientUuid = submittedProof.clientProofUuid;

      expect(await db.select(db.surveys).get(), isEmpty);
      expect(await db.select(db.speedPoints).get(), isEmpty);
      final photos = await db.select(db.photos).get();
      expect(photos.length, 2);
      expect(photos.map((photo) => photo.localPath).toSet(), {
        p.normalize(existingPhoto),
        p.normalize(missingPhoto),
      });
      expect(
        photos.every((photo) => photo.uploadStatus == 'legacyIncomplete'),
        isTrue,
      );
      expect(photos.every((photo) => photo.clientUuid.isNotEmpty), isTrue);
      expect(photos.map((photo) => photo.clientUuid).toSet().length, 2);

      final anomalyPhotoLinks = await db.select(db.anomalyPhotos).get();
      final proofPhotoLinks = await db.select(db.proofPhotos).get();
      expect(anomalyPhotoLinks.length, 3);
      expect(proofPhotoLinks.length, 1);
      expect(
        (await db.customSelect('PRAGMA foreign_key_check').get()),
        isEmpty,
      );

      await db.close();

      final reopened = _openV3(databaseFile);
      await reopened.customSelect('SELECT 1').getSingle();
      expect(
        (await reopened.select(reopened.anomalies).get())
            .map((row) => row.clientUuid)
            .toSet(),
        anomalies.map((row) => row.clientUuid).toSet(),
      );
      expect(
        (await reopened.select(reopened.detections).get()).single.clientUuid,
        detections.single.clientUuid,
      );
      expect(
        (await (reopened.select(
              reopened.workProofs,
            )..where((proof) => proof.id.equals('w-demo-proof'))).getSingle())
            .clientProofUuid,
        proofClientUuid,
      );
      expect(
        (await (reopened.select(
              reopened.workProofs,
            )..where((proof) => proof.id.equals('w-unprepared'))).getSingle())
            .clientProofUuid,
        isNull,
      );
      expect(
        (await (reopened.select(
              reopened.workProofs,
            )..where((proof) => proof.id.equals('w-submitted'))).getSingle())
            .clientProofUuid,
        submittedProofClientUuid,
      );
      expect(
        (await reopened.select(reopened.photos).get())
            .map((photo) => photo.clientUuid)
            .toSet(),
        photos.map((photo) => photo.clientUuid).toSet(),
      );
      expect((await reopened.select(reopened.anomalyPhotos).get()).length, 3);
      expect(
        (await reopened.customSelect('PRAGMA foreign_key_check').get()),
        isEmpty,
      );
      await reopened.close();
    },
  );

  test(
    'migrates populated v1 through v2 to v3 without losing linked data',
    () async {
      final databaseFile = File(p.join(tempDirectory.path, 'v1-to-v2.sqlite'));
      final anomalyPhotoPath = p.join(tempDirectory.path, 'anomaly.jpg');
      final proofPhotoPath = p.join(tempDirectory.path, 'proof.jpg');
      final videoPath = p.join(tempDirectory.path, 'legacy.mp4');
      _createV1Fixture(
        databaseFile,
        firstAnomalyPhotos: jsonEncode([anomalyPhotoPath]),
        secondAnomalyPhotos: '[]',
        proofPhotoPath: proofPhotoPath,
        videoPath: videoPath,
      );

      final v2 = _openV2(databaseFile);
      await v2.customSelect('SELECT 1').getSingle();

      expect(v2.schemaVersion, 2);
      final syncColumns = await v2
          .customSelect('PRAGMA table_info(sync_items)')
          .get();
      expect(
        syncColumns.any(
          (column) => column.read<String>('name') == 'source_snapshot_json',
        ),
        isFalse,
      );
      final syncItems = await v2
          .customSelect(
            'SELECT id, mission_id, mission_local_id, work_proof_local_id '
            'FROM sync_items ORDER BY id',
          )
          .get();
      expect(
        syncItems
            .map(
              (row) => (
                row.read<int>('id'),
                row.read<String?>('mission_local_id'),
                row.read<String?>('work_proof_local_id'),
              ),
            )
            .toSet(),
        containsAll({
          (81, 'm-rn1', null),
          (82, null, 'w-demo-proof'),
          (84, null, null),
        }),
      );
      expect(
        (await v2.select(v2.photos).get())
            .map((photo) => photo.localPath)
            .toSet(),
        {anomalyPhotoPath, proofPhotoPath},
      );
      expect(await v2.select(v2.anomalyPhotos).get(), hasLength(1));
      expect(await v2.select(v2.proofPhotos).get(), hasLength(1));
      await v2.close();

      final db = _openV3(databaseFile);
      await db.customSelect('SELECT 1').getSingle();

      expect(db.schemaVersion, 3);
      final upgradedItems = await db.select(db.syncItems).get();
      expect(upgradedItems, hasLength(7));
      expect(
        upgradedItems.every((item) => item.sourceSnapshotJson == null),
        isTrue,
      );
      expect(
        upgradedItems.singleWhere((item) => item.id == 81).missionLocalId,
        'm-rn1',
      );
      expect(
        upgradedItems.singleWhere((item) => item.id == 82).workProofLocalId,
        'w-demo-proof',
      );
      expect(
        upgradedItems.singleWhere((item) => item.id == 83).filePath,
        videoPath,
      );
      expect(
        (await db.select(db.photos).get())
            .map((photo) => photo.localPath)
            .toSet(),
        {anomalyPhotoPath, proofPhotoPath},
      );
      expect(await db.select(db.anomalyPhotos).get(), hasLength(1));
      expect(await db.select(db.proofPhotos).get(), hasLength(1));
      expect(await db.customSelect('PRAGMA foreign_key_check').get(), isEmpty);
      await db.close();
    },
  );

  test(
    'rolls back an invalid migration and succeeds when the fixture is repaired',
    () async {
      final databaseFile = File(p.join(tempDirectory.path, 'retry.sqlite'));
      _createV1Fixture(
        databaseFile,
        firstAnomalyPhotos: 'not-json',
        secondAnomalyPhotos: '[]',
        proofPhotoPath: null,
        videoPath: null,
      );

      final failed = _openV3(databaseFile);
      await expectLater(
        failed.customSelect('SELECT 1').getSingle(),
        throwsA(isA<FormatException>()),
      );
      await failed.close();

      var rollbackObserved = false;
      final retried = AppDatabase.forTesting(
        NativeDatabase(
          databaseFile,
          setup: (database) {
            final version = database
                .select('PRAGMA user_version')
                .single['user_version'];
            expect(version, 1);
            final v2Tables = database.select(
              "SELECT name FROM sqlite_master WHERE type = 'table' AND name = 'surveys'",
            );
            expect(v2Tables, isEmpty);
            final missionColumns = database.select(
              'PRAGMA table_info(missions)',
            );
            expect(
              missionColumns.any((row) => row['name'] == 'server_id'),
              isFalse,
            );
            database.execute(
              'UPDATE anomalies SET photos_json = ? WHERE id = ?',
              ['[]', 41],
            );
            database.execute('PRAGMA foreign_keys = ON');
            rollbackObserved = true;
          },
        ),
      );
      await retried.customSelect('SELECT 1').getSingle();
      expect(rollbackObserved, isTrue);
      expect(retried.schemaVersion, 3);
      expect(await retried.select(retried.anomalies).get(), hasLength(2));
      expect(
        (await retried.customSelect('PRAGMA foreign_key_check').get()),
        isEmpty,
      );
      await retried.close();
    },
  );

  test(
    'client UUID defaults are generated except for a new proof request',
    () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      expect(
        (await db.customSelect('PRAGMA foreign_keys').getSingle()).read<int>(
          'foreign_keys',
        ),
        1,
      );
      await db
          .into(db.missions)
          .insert(
            MissionsCompanion.insert(
              id: 'local-mission',
              route: 'RN1',
              label: 'Test',
              fromPk: 0,
              toPk: 100,
              startLat: 33,
              startLng: 10,
              endLat: 34,
              endLng: 11,
              totalSegments: 1,
              date: '2026-12-26',
            ),
          );
      await db
          .into(db.anomalies)
          .insert(
            AnomaliesCompanion.insert(
              missionId: 'local-mission',
              segmentIndex: 0,
              pk: 0,
              type: 'fishtail',
              source: 'manual',
              validatedBy: 'agent',
              createdAt: DateTime.utc(2026, 12, 26),
            ),
          );
      await db
          .into(db.detections)
          .insert(
            DetectionsCompanion.insert(
              missionId: 'local-mission',
              pk: 0,
              type: 'fishtail',
              confidence: 0.9,
              frameMs: 0,
              createdAt: DateTime.utc(2026, 12, 26),
            ),
          );
      await db
          .into(db.workProofs)
          .insert(
            WorkProofsCompanion.insert(
              id: 'new-proof',
              title: 'New proof',
              location: 'RN1',
              requiredJson: '[]',
            ),
          );
      await db
          .into(db.surveys)
          .insert(
            SurveysCompanion.insert(
              missionId: 'local-mission',
              startedAt: DateTime.utc(2026, 12, 26),
            ),
          );
      final survey = (await db.select(db.surveys).get()).single;
      await db
          .into(db.speedPoints)
          .insert(SpeedPointsCompanion.insert(missionId: 'local-mission'));
      await db
          .into(db.photos)
          .insert(PhotosCompanion.insert(localPath: 'new-photo.jpg'));

      expect(
        (await db.select(db.anomalies).get()).single.clientUuid,
        isNotNull,
      );
      expect(
        (await db.select(db.detections).get()).single.clientUuid,
        isNotNull,
      );
      expect(
        (await db.select(db.workProofs).get()).single.clientProofUuid,
        isNull,
      );
      expect(survey.clientUuid, isNotEmpty);
      expect(
        (await db.select(db.speedPoints).get()).single.clientUuid,
        isNotEmpty,
      );
      expect((await db.select(db.photos).get()).single.clientUuid, isNotEmpty);
      await expectLater(
        db
            .into(db.gpsPoints)
            .insert(
              GpsPointsCompanion.insert(
                missionId: 'missing-mission',
                lat: 33,
                lng: 10,
                pk: 0,
                ts: DateTime.utc(2026, 12, 26),
              ),
            ),
        throwsA(isA<sqlite3.SqliteException>()),
      );
    },
  );

  test(
    'RESTRICT foreign keys and sync dependency checks are enforced',
    () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      await db.customSelect('SELECT 1').getSingle();

      await db
          .into(db.missions)
          .insert(
            MissionsCompanion.insert(
              id: 'mission',
              route: 'RN1',
              label: 'Test',
              fromPk: 0,
              toPk: 100,
              startLat: 33,
              startLng: 10,
              endLat: 34,
              endLng: 11,
              totalSegments: 1,
              date: '2026-12-26',
            ),
          );
      final surveyId = await db
          .into(db.surveys)
          .insert(
            SurveysCompanion.insert(
              missionId: 'mission',
              startedAt: DateTime.utc(2026, 12, 26),
            ),
          );
      await db
          .into(db.workProofs)
          .insert(
            WorkProofsCompanion.insert(
              id: 'proof',
              title: 'Proof',
              location: 'RN1',
              requiredJson: '[]',
            ),
          );
      final photoId = await db
          .into(db.photos)
          .insert(PhotosCompanion.insert(localPath: 'photo.jpg'));
      final anomalyId = await db
          .into(db.anomalies)
          .insert(
            AnomaliesCompanion.insert(
              missionId: 'mission',
              surveyId: Value(surveyId),
              segmentIndex: 0,
              pk: 0,
              type: 'fishtail',
              source: 'manual',
              validatedBy: 'agent',
              createdAt: DateTime.utc(2026, 12, 26),
            ),
          );
      await db
          .into(db.detections)
          .insert(
            DetectionsCompanion.insert(
              missionId: 'mission',
              surveyId: Value(surveyId),
              pk: 0,
              type: 'fishtail',
              confidence: 0.9,
              frameMs: 0,
              createdAt: DateTime.utc(2026, 12, 26),
            ),
          );
      final speedPointId = await db
          .into(db.speedPoints)
          .insert(
            SpeedPointsCompanion.insert(
              missionId: 'mission',
              surveyId: Value(surveyId),
            ),
          );
      await db
          .into(db.speedMeasures)
          .insert(
            SpeedMeasuresCompanion.insert(
              missionId: 'mission',
              speedPointId: Value(speedPointId),
              segmentIndex: 0,
              speedKmh: 50,
              createdAt: DateTime.utc(2026, 12, 26),
            ),
          );
      await db
          .into(db.gpsPoints)
          .insert(
            GpsPointsCompanion.insert(
              missionId: 'mission',
              surveyId: Value(surveyId),
              lat: 33,
              lng: 10,
              pk: 0,
              ts: DateTime.utc(2026, 12, 26),
            ),
          );
      await db
          .into(db.syncItems)
          .insert(
            SyncItemsCompanion.insert(
              missionId: 'mission',
              missionLocalId: const Value('mission'),
              surveyLocalId: Value(surveyId),
              workProofLocalId: const Value('proof'),
              kind: 'test',
              totalBytes: 1,
            ),
          );
      await db
          .into(db.anomalyPhotos)
          .insert(
            AnomalyPhotosCompanion.insert(
              anomalyId: anomalyId,
              photoId: photoId,
            ),
          );
      await db
          .into(db.proofPhotos)
          .insert(
            ProofPhotosCompanion.insert(workProofId: 'proof', photoId: photoId),
          );

      Future<void> expectDeleteRestricted(String sql) async {
        await expectLater(
          db.customStatement(sql),
          throwsA(isA<sqlite3.SqliteException>()),
        );
      }

      await expectDeleteRestricted("DELETE FROM missions WHERE id = 'mission'");
      await expectDeleteRestricted('DELETE FROM surveys WHERE id = $surveyId');
      await expectDeleteRestricted(
        'DELETE FROM speed_points WHERE id = $speedPointId',
      );
      await expectDeleteRestricted(
        'DELETE FROM anomalies WHERE id = $anomalyId',
      );
      await expectDeleteRestricted(
        "DELETE FROM work_proofs WHERE id = 'proof'",
      );
      await expectDeleteRestricted('DELETE FROM photos WHERE id = $photoId');

      final dependencyItemId = await db
          .into(db.syncItems)
          .insert(
            SyncItemsCompanion.insert(
              missionId: 'legacy-owner',
              kind: 'dependency-test',
              totalBytes: 1,
            ),
          );
      final prerequisiteItemId = await db
          .into(db.syncItems)
          .insert(
            SyncItemsCompanion.insert(
              missionId: 'legacy-owner',
              kind: 'dependency-test',
              totalBytes: 1,
            ),
          );
      await expectLater(
        db
            .into(db.syncItemDependencies)
            .insert(
              SyncItemDependenciesCompanion.insert(
                syncItemId: dependencyItemId,
                dependsOnSyncItemId: dependencyItemId,
              ),
            ),
        throwsA(isA<sqlite3.SqliteException>()),
      );
      await expectLater(
        db
            .into(db.syncItemDependencies)
            .insert(
              SyncItemDependenciesCompanion.insert(
                syncItemId: dependencyItemId,
                dependsOnSyncItemId: 999999,
              ),
            ),
        throwsA(isA<sqlite3.SqliteException>()),
      );
      await db
          .into(db.syncItemDependencies)
          .insert(
            SyncItemDependenciesCompanion.insert(
              syncItemId: dependencyItemId,
              dependsOnSyncItemId: prerequisiteItemId,
            ),
          );
      await expectDeleteRestricted(
        'DELETE FROM sync_items WHERE id = $dependencyItemId',
      );
      await expectDeleteRestricted(
        'DELETE FROM sync_items WHERE id = $prerequisiteItemId',
      );
    },
  );

  test('unique identifiers and photo paths reject duplicates', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await db.customSelect('SELECT 1').getSingle();

    Future<int> insertMission(String id, String? serverId) => db
        .into(db.missions)
        .insert(
          MissionsCompanion.insert(
            id: id,
            serverId: Value(serverId),
            route: 'RN1',
            label: id,
            fromPk: 0,
            toPk: 100,
            startLat: 33,
            startLng: 10,
            endLat: 34,
            endLng: 11,
            totalSegments: 1,
            date: '2026-12-26',
          ),
        );

    await insertMission('m1', 'server-mission');
    await expectLater(
      insertMission('m2', 'server-mission'),
      throwsA(isA<sqlite3.SqliteException>()),
    );
    await insertMission('m2', null);

    await db
        .into(db.anomalies)
        .insert(
          AnomaliesCompanion.insert(
            missionId: 'm1',
            clientUuid: const Value('anomaly-uuid'),
            segmentIndex: 0,
            pk: 0,
            type: 'fishtail',
            source: 'manual',
            validatedBy: 'agent',
            createdAt: DateTime.utc(2026, 12, 26),
          ),
        );
    await expectLater(
      db
          .into(db.anomalies)
          .insert(
            AnomaliesCompanion.insert(
              missionId: 'm1',
              clientUuid: const Value('anomaly-uuid'),
              segmentIndex: 1,
              pk: 1,
              type: 'fishtail',
              source: 'manual',
              validatedBy: 'agent',
              createdAt: DateTime.utc(2026, 12, 26),
            ),
          ),
      throwsA(isA<sqlite3.SqliteException>()),
    );

    await db
        .into(db.detections)
        .insert(
          DetectionsCompanion.insert(
            missionId: 'm1',
            clientUuid: const Value('detection-uuid'),
            pk: 0,
            type: 'fishtail',
            confidence: 0.9,
            frameMs: 0,
            createdAt: DateTime.utc(2026, 12, 26),
          ),
        );
    await expectLater(
      db
          .into(db.detections)
          .insert(
            DetectionsCompanion.insert(
              missionId: 'm1',
              clientUuid: const Value('detection-uuid'),
              pk: 1,
              type: 'fishtail',
              confidence: 0.8,
              frameMs: 1,
              createdAt: DateTime.utc(2026, 12, 26),
            ),
          ),
      throwsA(isA<sqlite3.SqliteException>()),
    );

    await db
        .into(db.surveys)
        .insert(
          SurveysCompanion.insert(
            missionId: 'm1',
            clientUuid: const Value('survey-uuid'),
            startedAt: DateTime.utc(2026, 12, 26),
          ),
        );
    await expectLater(
      db
          .into(db.surveys)
          .insert(
            SurveysCompanion.insert(
              missionId: 'm1',
              clientUuid: const Value('survey-uuid'),
              startedAt: DateTime.utc(2026, 12, 27),
            ),
          ),
      throwsA(isA<sqlite3.SqliteException>()),
    );

    await db
        .into(db.speedPoints)
        .insert(
          SpeedPointsCompanion.insert(
            missionId: 'm1',
            clientUuid: const Value('speed-point-uuid'),
          ),
        );
    await expectLater(
      db
          .into(db.speedPoints)
          .insert(
            SpeedPointsCompanion.insert(
              missionId: 'm1',
              clientUuid: const Value('speed-point-uuid'),
            ),
          ),
      throwsA(isA<sqlite3.SqliteException>()),
    );

    await db
        .into(db.photos)
        .insert(
          PhotosCompanion.insert(
            localPath: 'unique-photo.jpg',
            clientUuid: const Value('photo-uuid'),
          ),
        );
    await expectLater(
      db
          .into(db.photos)
          .insert(
            PhotosCompanion.insert(
              localPath: 'unique-photo.jpg',
              clientUuid: const Value('another-photo-uuid'),
            ),
          ),
      throwsA(isA<sqlite3.SqliteException>()),
    );
    await expectLater(
      db
          .into(db.photos)
          .insert(
            PhotosCompanion.insert(
              localPath: 'another-photo.jpg',
              clientUuid: const Value('photo-uuid'),
            ),
          ),
      throwsA(isA<sqlite3.SqliteException>()),
    );

    await db
        .into(db.workProofs)
        .insert(
          WorkProofsCompanion.insert(
            id: 'proof1',
            proofRequestServerId: const Value('request-uuid'),
            clientProofUuid: const Value('client-proof-uuid'),
            title: 'Proof 1',
            location: 'RN1',
            requiredJson: '[]',
          ),
        );
    await expectLater(
      db
          .into(db.workProofs)
          .insert(
            WorkProofsCompanion.insert(
              id: 'proof2',
              proofRequestServerId: const Value('request-uuid'),
              title: 'Proof 2',
              location: 'RN1',
              requiredJson: '[]',
            ),
          ),
      throwsA(isA<sqlite3.SqliteException>()),
    );
    await expectLater(
      db
          .into(db.workProofs)
          .insert(
            WorkProofsCompanion.insert(
              id: 'proof3',
              clientProofUuid: const Value('client-proof-uuid'),
              title: 'Proof 3',
              location: 'RN1',
              requiredJson: '[]',
            ),
          ),
      throwsA(isA<sqlite3.SqliteException>()),
    );
  });

  test(
    'SyncItems mission owner RESTRICT blocks only that mission deletion',
    () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      await db.customSelect('SELECT 1').getSingle();
      await db
          .into(db.missions)
          .insert(
            MissionsCompanion.insert(
              id: 'mission-owner',
              route: 'RN1',
              label: 'Test',
              fromPk: 0,
              toPk: 100,
              startLat: 33,
              startLng: 10,
              endLat: 34,
              endLng: 11,
              totalSegments: 1,
              date: '2026-12-26',
            ),
          );
      await db
          .into(db.syncItems)
          .insert(
            SyncItemsCompanion.insert(
              missionId: 'legacy-value',
              missionLocalId: const Value('mission-owner'),
              kind: 'owner-test',
              totalBytes: 1,
            ),
          );

      await expectLater(
        (db.delete(
          db.missions,
        )..where((mission) => mission.id.equals('mission-owner'))).go(),
        throwsA(isA<sqlite3.SqliteException>()),
      );
    },
  );

  test(
    'SyncItems proof owner RESTRICT blocks only that proof deletion',
    () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      await db.customSelect('SELECT 1').getSingle();
      await db
          .into(db.workProofs)
          .insert(
            WorkProofsCompanion.insert(
              id: 'proof-owner',
              title: 'Test',
              location: 'RN1',
              requiredJson: '[]',
            ),
          );
      await db
          .into(db.syncItems)
          .insert(
            SyncItemsCompanion.insert(
              missionId: 'legacy-value',
              workProofLocalId: const Value('proof-owner'),
              kind: 'owner-test',
              totalBytes: 1,
            ),
          );

      await expectLater(
        (db.delete(
          db.workProofs,
        )..where((proof) => proof.id.equals('proof-owner'))).go(),
        throwsA(isA<sqlite3.SqliteException>()),
      );
    },
  );

  test(
    'SyncItemDependencies RESTRICT blocks only the referenced item deletion',
    () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      await db.customSelect('SELECT 1').getSingle();
      final dependentId = await db
          .into(db.syncItems)
          .insert(
            SyncItemsCompanion.insert(
              missionId: 'legacy-value',
              kind: 'dependency-test',
              totalBytes: 1,
            ),
          );
      final prerequisiteId = await db
          .into(db.syncItems)
          .insert(
            SyncItemsCompanion.insert(
              missionId: 'legacy-value',
              kind: 'dependency-test',
              totalBytes: 1,
            ),
          );
      await db
          .into(db.syncItemDependencies)
          .insert(
            SyncItemDependenciesCompanion.insert(
              syncItemId: dependentId,
              dependsOnSyncItemId: prerequisiteId,
            ),
          );

      await expectLater(
        (db.delete(
          db.syncItems,
        )..where((item) => item.id.equals(prerequisiteId))).go(),
        throwsA(isA<sqlite3.SqliteException>()),
      );
    },
  );
}

AppDatabase _openV2(File file) => _V2AppDatabase(
  NativeDatabase(
    file,
    setup: (database) => database.execute('PRAGMA foreign_keys = ON'),
  ),
);

AppDatabase _openV3(File file) => AppDatabase.forTesting(
  NativeDatabase(
    file,
    setup: (database) => database.execute('PRAGMA foreign_keys = ON'),
  ),
);

class _V2AppDatabase extends AppDatabase {
  _V2AppDatabase(super.executor) : super.forTesting();

  @override
  int get schemaVersion => 2;
}

void _createV1Fixture(
  File file, {
  required String firstAnomalyPhotos,
  required String secondAnomalyPhotos,
  required String? proofPhotoPath,
  required String? videoPath,
}) {
  final database = sqlite3.sqlite3.open(file.path);
  try {
    database.execute('PRAGMA foreign_keys = ON');
    database.execute('''
      CREATE TABLE agents (
        badge TEXT NOT NULL PRIMARY KEY,
        full_name TEXT NOT NULL,
        pin_hash TEXT NOT NULL,
        salt TEXT NOT NULL
      )
    ''');
    database.execute('''
      CREATE TABLE missions (
        id TEXT NOT NULL PRIMARY KEY,
        route TEXT NOT NULL,
        label TEXT NOT NULL,
        from_pk INTEGER NOT NULL,
        to_pk INTEGER NOT NULL,
        start_lat REAL NOT NULL,
        start_lng REAL NOT NULL,
        end_lat REAL NOT NULL,
        end_lng REAL NOT NULL,
        total_segments INTEGER NOT NULL,
        done_segments INTEGER NOT NULL DEFAULT 0,
        speed_limit INTEGER NOT NULL DEFAULT 90,
        status TEXT NOT NULL DEFAULT 'todo',
        offline_ready INTEGER NOT NULL DEFAULT 0,
        date TEXT NOT NULL
      )
    ''');
    database.execute('''
      CREATE TABLE anomalies (
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        mission_id TEXT NOT NULL REFERENCES missions(id),
        segment_index INTEGER NOT NULL,
        pk INTEGER NOT NULL,
        type TEXT NOT NULL,
        side TEXT NOT NULL DEFAULT 'right',
        severity TEXT NOT NULL DEFAULT 'medium',
        comment TEXT NOT NULL DEFAULT '',
        photos_json TEXT NOT NULL DEFAULT '[]',
        source TEXT NOT NULL,
        validated_by TEXT NOT NULL,
        created_at INTEGER NOT NULL,
        synced INTEGER NOT NULL DEFAULT 0
      )
    ''');
    database.execute('''
      CREATE TABLE detections (
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        mission_id TEXT NOT NULL REFERENCES missions(id),
        pk INTEGER NOT NULL,
        type TEXT NOT NULL,
        confidence REAL NOT NULL,
        frame_ms INTEGER NOT NULL,
        status TEXT NOT NULL DEFAULT 'pending',
        created_at INTEGER NOT NULL,
        synced INTEGER NOT NULL DEFAULT 0
      )
    ''');
    database.execute('''
      CREATE TABLE speed_measures (
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        mission_id TEXT NOT NULL REFERENCES missions(id),
        segment_index INTEGER NOT NULL,
        speed_kmh REAL NOT NULL,
        attached INTEGER NOT NULL DEFAULT 0,
        created_at INTEGER NOT NULL,
        synced INTEGER NOT NULL DEFAULT 0
      )
    ''');
    database.execute('''
      CREATE TABLE gps_points (
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        mission_id TEXT NOT NULL REFERENCES missions(id),
        lat REAL NOT NULL,
        lng REAL NOT NULL,
        pk INTEGER NOT NULL,
        ts INTEGER NOT NULL,
        synced INTEGER NOT NULL DEFAULT 0
      )
    ''');
    database.execute('''
      CREATE TABLE sync_items (
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        mission_id TEXT NOT NULL,
        kind TEXT NOT NULL,
        detail TEXT NOT NULL DEFAULT '',
        file_path TEXT,
        total_bytes INTEGER NOT NULL,
        sent_bytes INTEGER NOT NULL DEFAULT 0,
        status TEXT NOT NULL DEFAULT 'pending'
      )
    ''');
    database.execute('''
      CREATE TABLE work_proofs (
        id TEXT NOT NULL PRIMARY KEY,
        title TEXT NOT NULL,
        location TEXT NOT NULL,
        required_json TEXT NOT NULL,
        checklist_json TEXT NOT NULL DEFAULT '[]',
        after_photo_path TEXT,
        status TEXT NOT NULL DEFAULT 'toVerify'
      )
    ''');

    database.execute('INSERT INTO agents VALUES (?, ?, ?, ?)', [
      'AG-1',
      'Test Agent',
      'hash',
      'salt',
    ]);
    for (final id in ['m-rn1', 'm-rn19', 'm-rl941']) {
      database.execute(
        'INSERT INTO missions '
        '(id, route, label, from_pk, to_pk, start_lat, start_lng, end_lat, '
        'end_lng, total_segments, date) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)',
        [id, 'RN1', 'Fixture', 0, 100, 33.0, 10.0, 34.0, 11.0, 1, '2026-12-26'],
      );
    }
    database.execute(
      'INSERT INTO anomalies VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)',
      [
        41,
        'm-rn1',
        0,
        25,
        'fishtail',
        'right',
        'medium',
        'first',
        firstAnomalyPhotos,
        'manual',
        'AG-1',
        1790000000,
        0,
      ],
    );
    database.execute(
      'INSERT INTO anomalies VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)',
      [
        42,
        'm-rn1',
        0,
        30,
        'fishtail',
        'left',
        'high',
        'second',
        secondAnomalyPhotos,
        'manual',
        'AG-1',
        1790000001,
        0,
      ],
    );
    database.execute(
      'INSERT INTO detections VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)',
      [51, 'm-rn1', 35, 'fishtail', 0.9, 120, 'pending', 1790000002, 0],
    );
    database.execute(
      'INSERT INTO speed_measures VALUES (?, ?, ?, ?, ?, ?, ?)',
      [61, 'm-rn1', 0, 82.5, 1, 1790000003, 0],
    );
    database.execute('INSERT INTO gps_points VALUES (?, ?, ?, ?, ?, ?, ?)', [
      71,
      'm-rn1',
      33.1,
      10.1,
      45,
      1790000004,
      0,
    ]);
    database.execute('INSERT INTO sync_items VALUES (?, ?, ?, ?, ?, ?, ?, ?)', [
      81,
      'm-rn1',
      'track',
      'mission task',
      null,
      100,
      0,
      'pending',
    ]);
    database.execute('INSERT INTO sync_items VALUES (?, ?, ?, ?, ?, ?, ?, ?)', [
      82,
      'w-demo-proof',
      'proof',
      'legacy proof task',
      null,
      200,
      20,
      'failed',
    ]);
    database.execute('INSERT INTO sync_items VALUES (?, ?, ?, ?, ?, ?, ?, ?)', [
      83,
      'm-rn1',
      'video',
      'legacy video',
      videoPath,
      300,
      50,
      'pending',
    ]);
    database.execute('INSERT INTO sync_items VALUES (?, ?, ?, ?, ?, ?, ?, ?)', [
      84,
      'orphan-mission',
      'video',
      'orphan video task',
      null,
      50,
      0,
      'pending',
    ]);
    database.execute('INSERT INTO sync_items VALUES (?, ?, ?, ?, ?, ?, ?, ?)', [
      85,
      'm-rn1',
      'unknown',
      'unknown task kind',
      null,
      50,
      0,
      'pending',
    ]);
    database.execute('INSERT INTO sync_items VALUES (?, ?, ?, ?, ?, ?, ?, ?)', [
      86,
      'm-rn1',
      'anomalies',
      'mission anomalies',
      null,
      100,
      0,
      'pending',
    ]);
    database.execute('INSERT INTO sync_items VALUES (?, ?, ?, ?, ?, ?, ?, ?)', [
      87,
      'm-rn1',
      'radar',
      'mission radar',
      null,
      100,
      0,
      'pending',
    ]);
    database.execute('INSERT INTO work_proofs VALUES (?, ?, ?, ?, ?, ?, ?)', [
      'w-demo-proof',
      'Demo work',
      'RN1 · PK 0',
      '["before","after"]',
      '["after"]',
      proofPhotoPath,
      'ready',
    ]);
    database.execute('INSERT INTO work_proofs VALUES (?, ?, ?, ?, ?, ?, ?)', [
      'w-unprepared',
      'Unprepared request',
      'RN1 · PK 0',
      '["before","after"]',
      '[]',
      null,
      'toVerify',
    ]);
    database.execute('INSERT INTO work_proofs VALUES (?, ?, ?, ?, ?, ?, ?)', [
      'w-submitted',
      'Submitted proof',
      'RN1 · PK 10',
      '["before"]',
      '["before"]',
      null,
      'sent',
    ]);
    database.execute('PRAGMA user_version = 1');
  } finally {
    database.close();
  }
}
