import 'dart:async';
import 'dart:convert';
import 'dart:ui' show Rect;

import 'package:camera/camera.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:tunrap_agent/core/db/app_database.dart';
import 'package:tunrap_agent/core/db/providers.dart';
import 'package:tunrap_agent/core/domain/anomaly_type.dart';
import 'package:tunrap_agent/features/survey/detector.dart';
import 'package:tunrap_agent/features/survey/detector_provider.dart';
import 'package:tunrap_agent/features/survey/survey_controller.dart';
import 'package:tunrap_agent/features/survey/survey_state.dart';

void main() {
  late AppDatabase db;
  late ProviderContainer container;
  late _TestSurveyDevice device;
  late _TestDetector detector;
  late Mission mission;
  late SurveyController controller;

  Future<void> setUpController({bool detectorStartFails = false}) async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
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
    mission = await db.select(db.missions).getSingle();
    device = _TestSurveyDevice();
    detector = _TestDetector(startFails: detectorStartFails);
    container = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        surveyDeviceProvider.overrideWithValue(device),
        detectorProvider.overrideWithValue(detector),
      ],
    );
    controller = container.read(surveyProvider.notifier);
  }

  tearDown(() async {
    container.dispose();
    await device.dispose();
    await detector.dispose();
    await db.close();
  });

  test(
    'creates a Survey and associates GPS, detections and anomalies',
    () async {
      await setUpController();

      expect(await controller.start(mission, null), SurveyStartResult.started);
      final survey = await db.select(db.surveys).getSingle();
      expect(controller.state.surveyId, survey.id);
      expect(survey.clientUuid, isNotEmpty);
      expect(survey.endedAt, isNull);

      device.positions.add(
        Position(
          latitude: 33.1,
          longitude: 10.1,
          timestamp: DateTime.utc(2026, 12, 26),
          accuracy: 1,
          altitude: 0,
          altitudeAccuracy: 0,
          heading: 0,
          headingAccuracy: 0,
          speed: 5,
          speedAccuracy: 0,
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final gpsPoint = await db.select(db.gpsPoints).getSingle();
      expect(gpsPoint.surveyId, survey.id);

      detector.emit(
        const DetectedDefect(
          type: AnomalyType.fishtail,
          confidence: 0.9,
          box: Rect.fromLTWH(0.1, 0.1, 0.2, 0.2),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      final detection = await db.select(db.detections).getSingle();
      expect(detection.surveyId, survey.id);
      final bbox = jsonDecode(detection.bboxJson!) as Map<String, dynamic>;
      expect(bbox['x'], closeTo(0.1, 1e-12));
      expect(bbox['y'], closeTo(0.1, 1e-12));
      expect(bbox['width'], closeTo(0.2, 1e-12));
      expect(bbox['height'], closeTo(0.2, 1e-12));

      await controller.confirm();
      final anomaly = await db.select(db.anomalies).getSingle();
      expect(anomaly.surveyId, survey.id);

      await controller.stop();
      final closed = await (db.select(
        db.surveys,
      )..where((row) => row.id.equals(survey.id))).getSingle();
      expect(closed.endedAt, isNotNull);
      expect(closed.syncStatus, 'pending');
      expect(controller.state.recording, isFalse);
      expect(controller.state.surveyId, isNull);
    },
  );

  test(
    'resumes the same Survey and does not derive elapsed time from startedAt',
    () async {
      await setUpController();
      final originalUuid = await db
          .into(db.surveys)
          .insertReturning(
            SurveysCompanion.insert(
              missionId: mission.id,
              startedAt: DateTime.utc(2020),
            ),
          );

      expect(
        await controller.resume(mission, originalUuid.id, null),
        SurveyStartResult.started,
      );
      expect(controller.state.surveyId, originalUuid.id);
      expect(controller.state.elapsed, Duration.zero);
      expect(await db.select(db.surveys).get(), hasLength(1));
      expect(
        (await db.select(db.surveys).getSingle()).clientUuid,
        originalUuid.clientUuid,
      );

      await controller.stop();
    },
  );

  test(
    'requires explicit recovery and reports multiple open Surveys',
    () async {
      await setUpController();
      final firstId = await db
          .into(db.surveys)
          .insert(
            SurveysCompanion.insert(
              missionId: mission.id,
              startedAt: DateTime.utc(2026, 1),
            ),
          );
      await db
          .into(db.surveys)
          .insert(
            SurveysCompanion.insert(
              missionId: mission.id,
              startedAt: DateTime.utc(2026, 2),
            ),
          );

      expect(
        await controller.start(mission, null),
        SurveyStartResult.inconsistent,
      );
      expect(
        controller.state.recoveryStatus,
        SurveyRecoveryStatus.inconsistent,
      );
      expect(device.permissionRequests, 0);
      expect(await db.select(db.surveys).get(), hasLength(2));

      expect(await controller.closeInterruptedSurvey(firstId), isTrue);
      expect(controller.state.recoveryStatus, SurveyRecoveryStatus.available);
      expect(
        await controller.start(mission, null),
        SurveyStartResult.recoveryRequired,
      );
      expect(await db.select(db.surveys).get(), hasLength(2));
    },
  );

  test(
    'failed detector initialization cleans up without creating a Survey',
    () async {
      await setUpController(detectorStartFails: true);

      await expectLater(
        controller.start(mission, null),
        throwsA(isA<StateError>()),
      );
      expect(await db.select(db.surveys).get(), isEmpty);
      expect(detector.stopCalls, 1);
      expect(device.wakelockDisableCalls, 1);
      expect(controller.state.recording, isFalse);
    },
  );

  test('prevents concurrent Survey starts', () async {
    await setUpController();
    device.permissionGate = Completer<void>();
    device.permissionStarted = Completer<void>();
    final firstStart = controller.start(mission, null);
    await device.permissionStarted!.future;

    expect(
      await controller.start(mission, null),
      SurveyStartResult.alreadyActive,
    );
    device.permissionGate!.complete();
    expect(await firstStart, SurveyStartResult.started);
    expect(await db.select(db.surveys).get(), hasLength(1));

    await controller.stop();
  });

  test(
    'reports GPS write failures and keeps collection state unchanged',
    () async {
      await setUpController();
      final reportedErrors = <FlutterErrorDetails>[];
      final previousHandler = FlutterError.onError;
      FlutterError.onError = reportedErrors.add;
      addTearDown(() => FlutterError.onError = previousHandler);

      expect(await controller.start(mission, null), SurveyStartResult.started);
      await db.customStatement('''
      CREATE TRIGGER fail_gps_insert BEFORE INSERT ON gps_points
      BEGIN SELECT RAISE(ABORT, 'gps write failed'); END
    ''');
      device.positions.add(_position());
      await Future<void>.delayed(const Duration(milliseconds: 30));

      expect(reportedErrors, hasLength(1));
      expect(reportedErrors.single.exception, isNotNull);
      expect(controller.state.recording, isTrue);
      expect(controller.state.pk, isNull);
      expect(await db.select(db.gpsPoints).get(), isEmpty);

      await controller.stop();
    },
  );

  test('reports failed detection writes and allows a later retry', () async {
    await setUpController();
    final reportedErrors = <FlutterErrorDetails>[];
    final previousHandler = FlutterError.onError;
    FlutterError.onError = reportedErrors.add;
    addTearDown(() => FlutterError.onError = previousHandler);

    expect(await controller.start(mission, null), SurveyStartResult.started);
    device.positions.add(_position());
    await Future<void>.delayed(const Duration(milliseconds: 30));
    await db.customStatement('''
      CREATE TRIGGER fail_detection_insert BEFORE INSERT ON detections
      BEGIN SELECT RAISE(ABORT, 'detection write failed'); END
    ''');
    const defect = DetectedDefect(
      type: AnomalyType.fishtail,
      confidence: 0.9,
      box: Rect.fromLTWH(0.1, 0.1, 0.2, 0.2),
    );
    detector.emit(defect);
    await Future<void>.delayed(const Duration(milliseconds: 30));

    expect(reportedErrors, hasLength(1));
    expect(controller.state.recording, isTrue);
    expect(controller.state.pending, isNull);
    expect(controller.state.detectionCount, 0);
    expect(await db.select(db.detections).get(), isEmpty);

    await db.customStatement('DROP TRIGGER fail_detection_insert');
    detector.emit(defect);
    await Future<void>.delayed(const Duration(milliseconds: 30));
    expect(await db.select(db.detections).get(), hasLength(1));
    expect(controller.state.pending, isNotNull);
    expect(controller.state.detectionCount, 1);

    await controller.stop();
  });
}

Position _position() => Position(
  latitude: 33.1,
  longitude: 10.1,
  timestamp: DateTime.utc(2026, 12, 26),
  accuracy: 1,
  altitude: 0,
  altitudeAccuracy: 0,
  heading: 0,
  headingAccuracy: 0,
  speed: 5,
  speedAccuracy: 0,
);

class _TestSurveyDevice extends SurveyDevice {
  final positions = StreamController<Position>.broadcast(sync: true);
  Completer<void>? permissionGate;
  Completer<void>? permissionStarted;
  int permissionRequests = 0;
  int wakelockDisableCalls = 0;

  @override
  Future<bool> requestLocationPermission() async {
    permissionRequests++;
    permissionStarted?.complete();
    await permissionGate?.future;
    return true;
  }

  @override
  Stream<Position> getPositionStream() => positions.stream;

  @override
  Future<void> enableWakelock() async {}

  @override
  Future<void> disableWakelock() async {
    wakelockDisableCalls++;
  }

  Future<void> dispose() => positions.close();
}

class _TestDetector implements DefectDetector {
  _TestDetector({this.startFails = false});

  final bool startFails;
  final _events = StreamController<DetectedDefect>.broadcast(sync: true);
  int stopCalls = 0;

  @override
  Stream<DetectedDefect> get stream => _events.stream;

  @override
  Future<void> start(CameraController? camera) async {
    if (startFails) throw StateError('detector failed');
  }

  @override
  Future<void> stop() async {
    stopCalls++;
  }

  void emit(DetectedDefect defect) => _events.add(defect);

  Future<void> dispose() => _events.close();
}
