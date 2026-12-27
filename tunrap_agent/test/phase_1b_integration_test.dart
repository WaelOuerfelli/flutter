import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:path/path.dart' as p;
import 'package:tunrap_agent/core/db/app_database.dart';
import 'package:tunrap_agent/core/db/providers.dart';
import 'package:tunrap_agent/core/domain/anomaly_type.dart';
import 'package:tunrap_agent/features/survey/detector.dart';
import 'package:tunrap_agent/features/survey/detector_provider.dart';
import 'package:tunrap_agent/features/survey/speed_point_repository.dart';
import 'package:tunrap_agent/features/survey/survey_controller.dart';
import 'package:tunrap_agent/features/sync/sync_queue_repository.dart';
import 'package:tunrap_agent/features/sync/sync_service.dart';
import 'package:tunrap_agent/features/sync/sync_transport.dart';
import 'package:tunrap_agent/features/works/work_proof_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'integrates Survey, photos, radar, proof, queue and restart recovery',
    () async {
      final root = await Directory.systemTemp.createTemp('phase-1b-e2e-');
      var db = _openDatabase(File(p.join(root.path, 'tunrap.sqlite')));
      ProviderContainer? container;
      _FakeSurveyDevice? device;
      _FakeDetector? detector;
      SurveyController? controller;

      addTearDown(() async {
        final activeController = controller;
        if (activeController != null && activeController.state.recording) {
          await activeController.stop();
        }
        container?.dispose();
        await device?.dispose();
        await detector?.dispose();
        await db.close();
        if (await root.exists()) await root.delete(recursive: true);
      });

      await _insertMission(db);
      final mission = await db.select(db.missions).getSingle();
      final activeDevice = _FakeSurveyDevice();
      final activeDetector = _FakeDetector();
      device = activeDevice;
      detector = activeDetector;
      final activeContainer = ProviderContainer(
        overrides: [
          databaseProvider.overrideWithValue(db),
          surveyDeviceProvider.overrideWithValue(activeDevice),
          detectorProvider.overrideWithValue(activeDetector),
        ],
      );
      container = activeContainer;
      final activeSurveyController = activeContainer.read(
        surveyProvider.notifier,
      );
      controller = activeSurveyController;

      expect(
        await activeSurveyController.start(mission, null),
        SurveyStartResult.started,
      );
      final surveyId = activeSurveyController.state.surveyId!;
      activeDevice.positions.add(_position());
      await _waitFor(
        () async => activeSurveyController.state.gpsSnapshot != null,
      );
      final gpsSnapshot = activeSurveyController.state.gpsSnapshot!;
      final gpsPoint = await db.select(db.gpsPoints).getSingle();
      expect(gpsPoint.surveyId, surveyId);

      final radar = SpeedPointRepository(db);
      final firstMeasure = await radar.addMeasure(
        missionId: mission.id,
        segmentIndex: activeSurveyController.state.segment ?? 0,
        speedKmh: 72,
        activeSurveyId: surveyId,
        gpsSnapshot: gpsSnapshot,
      );
      final secondMeasure = await radar.addMeasure(
        missionId: mission.id,
        segmentIndex: activeSurveyController.state.segment ?? 0,
        speedKmh: 81,
        activeSurveyId: surveyId,
        gpsSnapshot: gpsSnapshot,
      );
      expect(secondMeasure.speedPointId, firstMeasure.speedPointId);
      await radar.closeLot(
        missionId: mission.id,
        speedPointId: firstMeasure.speedPointId,
      );
      await activeSurveyController.stop();
      final survey = (await db.select(db.surveys).getSingle());
      expect(survey.endedAt, isNotNull);

      final anomalyPhoto = File(p.join(root.path, 'anomaly.jpg'));
      await anomalyPhoto.writeAsBytes([1, 2, 3]);
      final anomalyPhotoId = await db
          .into(db.photos)
          .insert(
            PhotosCompanion.insert(
              localPath: anomalyPhoto.path,
              contentType: const Value('image/jpeg'),
              sizeBytes: const Value(3),
              takenAt: Value(DateTime.now()),
            ),
          );
      final anomalyId = await db.transaction(() async {
        final id = await db
            .into(db.anomalies)
            .insert(
              AnomaliesCompanion.insert(
                missionId: mission.id,
                surveyId: Value(surveyId),
                segmentIndex: 0,
                pk: gpsSnapshot.estimatedPk,
                type: AnomalyType.fishtail.code,
                source: 'manual',
                validatedBy: 'AG-1',
                photosJson: Value(jsonEncode([anomalyPhoto.path])),
                createdAt: DateTime.now(),
              ),
            );
        await db
            .into(db.anomalyPhotos)
            .insert(
              AnomalyPhotosCompanion.insert(
                anomalyId: id,
                photoId: anomalyPhotoId,
              ),
            );
        return id;
      });

      await db
          .into(db.workProofs)
          .insert(
            WorkProofsCompanion.insert(
              id: 'proof-1',
              title: 'Bridge repair',
              location: 'RN1',
              requiredJson: '["before","after"]',
            ),
          );
      final proofPhoto = File(p.join(root.path, 'proof-after.jpg'));
      await proofPhoto.writeAsBytes([4, 5, 6, 7]);
      final proofRepository = WorkProofRepository(db);
      await proofRepository.toggleChecklistItem('proof-1', 'after');
      final proofPhotoId = await proofRepository.addAfterPhoto(
        proofId: 'proof-1',
        localPath: proofPhoto.path,
        sizeBytes: await proofPhoto.length(),
        takenAt: DateTime.now(),
        contentType: 'image/jpeg',
      );
      expect(await proofRepository.markReady('proof-1'), isTrue);
      final proofUuid =
          (await db.select(db.workProofs).getSingle()).clientProofUuid;
      expect(proofUuid, isNotNull);

      final failingTransport = _FailKindOnceTransport('radar');
      final syncService = SyncService(db, failingTransport);
      await syncService.collect();
      final beforeSend = await db.select(db.syncItems).get();
      final byKind = {for (final item in beforeSend) item.kind: item};
      expect(byKind.keys, {'anomalies', 'radar', 'track', 'proof'});
      expect(byKind['anomalies']!.missionLocalId, mission.id);
      expect(byKind['radar']!.missionLocalId, mission.id);
      expect(byKind['track']!.missionLocalId, mission.id);
      expect(byKind['proof']!.workProofLocalId, 'proof-1');
      expect(byKind.values.every((item) => item.surveyLocalId == null), isTrue);

      final anomalySnapshot = SyncSourceSnapshot.decode(
        byKind['anomalies']!.sourceSnapshotJson!,
      );
      expect(anomalySnapshot.sources['anomalies'], [anomalyId]);
      expect(anomalySnapshot.sources['anomalyPhotos'], [anomalyPhotoId]);
      expect(anomalySnapshot.links['anomalyPhotos'], [
        SyncSourceLink(sourceId: anomalyId, relatedId: anomalyPhotoId),
      ]);
      final proofSnapshot = SyncSourceSnapshot.decode(
        byKind['proof']!.sourceSnapshotJson!,
      );
      expect(proofSnapshot.ownerId, 'proof-1');
      expect(proofSnapshot.sources['proofPhotos'], [proofPhotoId]);
      final radarSnapshot = SyncSourceSnapshot.decode(
        byKind['radar']!.sourceSnapshotJson!,
      );
      expect(radarSnapshot.sources['speedMeasures'], [
        firstMeasure.measureId,
        secondMeasure.measureId,
      ]);
      expect(radarSnapshot.sources['speedPoints'], [firstMeasure.speedPointId]);

      expect(await syncService.run(), isFalse);
      final failedPoint = (await (db.select(
        db.speedPoints,
      )..where((row) => row.id.equals(firstMeasure.speedPointId))).getSingle());
      expect(failedPoint.syncStatus, 'pending');
      expect(
        (await (db.select(db.speedMeasures)
                  ..where((row) => row.id.equals(firstMeasure.measureId)))
                .getSingle())
            .synced,
        isFalse,
      );
      await (db.update(db.syncItems)
            ..where((item) => item.id.equals(byKind['radar']!.id)))
          .write(const SyncItemsCompanion(status: Value('sending')));

      activeContainer.dispose();
      container = null;
      controller = null;
      await activeDevice.dispose();
      device = null;
      await activeDetector.dispose();
      detector = null;
      await db.close();

      db = _openDatabase(File(p.join(root.path, 'tunrap.sqlite')));
      final reopenedRadarItem = await (db.select(
        db.syncItems,
      )..where((item) => item.id.equals(byKind['radar']!.id))).getSingle();
      final persistedSnapshot = reopenedRadarItem.sourceSnapshotJson;
      expect(reopenedRadarItem.status, 'sending');
      expect(persistedSnapshot, byKind['radar']!.sourceSnapshotJson);
      expect(await File(anomalyPhoto.path).exists(), isTrue);
      expect(await File(proofPhoto.path).exists(), isTrue);
      expect(
        (await db.select(db.anomalyPhotos).get()).single.photoId,
        anomalyPhotoId,
      );
      expect(
        (await db.select(db.proofPhotos).get()).single.photoId,
        proofPhotoId,
      );
      expect((await db.select(db.surveys).getSingle()).endedAt, isNotNull);
      expect(
        (await db.select(db.workProofs).getSingle()).clientProofUuid,
        proofUuid,
      );
      expect(await db.customSelect('PRAGMA foreign_key_check').get(), isEmpty);

      expect(await SyncService(db, _CompleteTransport()).run(), isTrue);
      final recoveredRadarItem = await (db.select(
        db.syncItems,
      )..where((item) => item.id.equals(byKind['radar']!.id))).getSingle();
      expect(recoveredRadarItem.status, 'sent');
      expect(recoveredRadarItem.attemptCount, 2);
      expect(
        (await (db.select(db.speedMeasures)
                  ..where((row) => row.id.equals(firstMeasure.measureId)))
                .getSingle())
            .synced,
        isTrue,
      );
      expect(
        (await (db.select(db.speedMeasures)
                  ..where((row) => row.id.equals(secondMeasure.measureId)))
                .getSingle())
            .synced,
        isTrue,
      );
      final sentPoint = await (db.select(
        db.speedPoints,
      )..where((row) => row.id.equals(firstMeasure.speedPointId))).getSingle();
      expect(sentPoint.syncStatus, 'sent');
      expect((await db.select(db.anomalies).getSingle()).synced, isTrue);
      expect((await db.select(db.gpsPoints).getSingle()).synced, isFalse);
      expect((await db.select(db.workProofs).getSingle()).status, 'sent');
      expect(
        (await db.select(db.photos).get()).every(
          (photo) => photo.uploadStatus == 'pending',
        ),
        isTrue,
      );
      expect(await db.customSelect('PRAGMA foreign_key_check').get(), isEmpty);
    },
  );
}

AppDatabase _openDatabase(File file) => AppDatabase.forTesting(
  NativeDatabase(
    file,
    setup: (database) => database.execute('PRAGMA foreign_keys = ON'),
  ),
);

Future<void> _insertMission(AppDatabase db) => db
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
        date: '2026-12-27',
      ),
    );

Position _position() => Position(
  latitude: 33.25,
  longitude: 10.25,
  timestamp: DateTime.now(),
  accuracy: 3,
  altitude: 0,
  altitudeAccuracy: 0,
  heading: 0,
  headingAccuracy: 0,
  speed: 5,
  speedAccuracy: 0,
);

Future<void> _waitFor(Future<bool> Function() condition) async {
  for (var attempt = 0; attempt < 50; attempt++) {
    if (await condition()) return;
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
  fail('Timed out waiting for the asynchronous Survey GPS write.');
}

class _FakeSurveyDevice extends SurveyDevice {
  final positions = StreamController<Position>.broadcast(sync: true);

  @override
  Future<bool> requestLocationPermission() async => true;

  @override
  Future<void> enableWakelock() async {}

  @override
  Future<void> disableWakelock() async {}

  @override
  Stream<Position> getPositionStream() => positions.stream;

  Future<void> dispose() => positions.close();
}

class _FakeDetector implements DefectDetector {
  final _stream = StreamController<DetectedDefect>.broadcast();

  @override
  Stream<DetectedDefect> get stream => _stream.stream;

  @override
  Future<void> start(CameraController? camera) async {}

  @override
  Future<void> stop() async {}

  Future<void> dispose() => _stream.close();
}

class _FailKindOnceTransport implements SyncTransport {
  _FailKindOnceTransport(this.kindToFail);

  final String kindToFail;
  bool _failed = false;

  @override
  Future<void> send(SyncItem item, void Function(int sent) onProgress) async {
    if (item.kind == kindToFail && !_failed) {
      _failed = true;
      onProgress(item.totalBytes ~/ 2);
      throw const TransportException('simulated interruption');
    }
    onProgress(item.totalBytes);
  }
}

class _CompleteTransport implements SyncTransport {
  @override
  Future<void> send(SyncItem item, void Function(int sent) onProgress) async {
    onProgress(item.totalBytes);
  }
}
