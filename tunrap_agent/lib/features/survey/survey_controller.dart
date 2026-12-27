import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:camera/camera.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../core/db/app_database.dart';
import '../../core/db/providers.dart';
import '../../core/domain/anomaly_type.dart';
import '../auth/session.dart';
import 'detector.dart';
import 'detector_provider.dart';
import 'pk_service.dart';
import 'survey_state.dart';

enum SurveyStartResult {
  started,
  locationDenied,
  recoveryRequired,
  inconsistent,
  alreadyActive,
}

class SurveyDevice {
  Future<bool> requestLocationPermission() async {
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    return permission != LocationPermission.denied &&
        permission != LocationPermission.deniedForever;
  }

  Stream<Position> getPositionStream() => Geolocator.getPositionStream(
    locationSettings: const LocationSettings(
      accuracy: LocationAccuracy.best,
      distanceFilter: 5,
    ),
  );

  Future<void> enableWakelock() => WakelockPlus.enable();

  Future<void> disableWakelock() => WakelockPlus.disable();
}

final surveyDeviceProvider = Provider<SurveyDevice>((ref) => SurveyDevice());

class SurveyController extends Notifier<SurveyState> {
  StreamSubscription<Position>? _pos;
  StreamSubscription<DetectedDefect>? _det;
  Timer? _timer;
  Mission? _mission;
  PkService? _pkService;
  int? _surveyId;
  int? _pendingId;
  bool _starting = false;
  bool _collecting = false;
  final _lastPkByType = <AnomalyType, int>{};

  AppDatabase get _db => ref.read(databaseProvider);

  @override
  SurveyState build() {
    ref.onDispose(_cancelAll);
    return const SurveyState();
  }

  void _cancelAll() {
    _pos?.cancel();
    _det?.cancel();
    _timer?.cancel();
  }

  Future<List<Survey>> _openSurveys() =>
      (_db.select(_db.surveys)..where((s) => s.endedAt.isNull())).get();

  SurveyStartResult? _recoveryResult(
    List<Survey> open,
    String missionId,
    int? resumeSurveyId,
  ) {
    if (open.length > 1) return SurveyStartResult.inconsistent;
    if (resumeSurveyId == null) {
      return open.isEmpty ? null : SurveyStartResult.recoveryRequired;
    }
    if (open.length != 1 ||
        open.single.id != resumeSurveyId ||
        open.single.missionId != missionId) {
      return SurveyStartResult.recoveryRequired;
    }
    return null;
  }

  void _setRecoveryState(List<Survey> open) {
    state = SurveyState(
      recoveryStatus: open.length > 1
          ? SurveyRecoveryStatus.inconsistent
          : open.isNotEmpty
          ? SurveyRecoveryStatus.available
          : SurveyRecoveryStatus.none,
    );
  }

  void updateRecoveryStatus(int openSurveyCount) {
    if (_starting || state.recording) return;
    state = SurveyState(
      recoveryStatus: openSurveyCount > 1
          ? SurveyRecoveryStatus.inconsistent
          : openSurveyCount == 1
          ? SurveyRecoveryStatus.available
          : SurveyRecoveryStatus.none,
    );
  }

  Future<SurveyStartResult> start(Mission m, CameraController? cam) =>
      _start(m, cam);

  /// Reprend la Survey sélectionnée sans restaurer les détections IA en attente.
  Future<SurveyStartResult> resume(
    Mission m,
    int surveyId,
    CameraController? cam,
  ) => _start(m, cam, resumeSurveyId: surveyId);

  Future<SurveyStartResult> _start(
    Mission m,
    CameraController? cam, {
    int? resumeSurveyId,
  }) async {
    if (_starting || state.recording) return SurveyStartResult.alreadyActive;
    _starting = true;
    state = state.copyWith(starting: true);

    final device = ref.read(surveyDeviceProvider);
    DefectDetector? detector;
    var detectorStartAttempted = false;
    var wakelockEnableAttempted = false;
    int? createdSurveyId;

    try {
      var open = await _openSurveys();
      var recovery = _recoveryResult(open, m.id, resumeSurveyId);
      if (recovery != null) {
        _setRecoveryState(open);
        return recovery;
      }

      if (!await device.requestLocationPermission()) {
        _setRecoveryState(open);
        return SurveyStartResult.locationDenied;
      }

      wakelockEnableAttempted = true;
      await device.enableWakelock();
      final activeDetector = ref.read(detectorProvider);
      detector = activeDetector;
      _det = activeDetector.stream.listen(
        _handleDefect,
        onError: (Object error, StackTrace stackTrace) =>
            _reportWriteFailure('détection IA', error, stackTrace),
      );
      detectorStartAttempted = true;
      await activeDetector.start(cam);

      final selection = await _db.transaction(() async {
        open = await _openSurveys();
        recovery = _recoveryResult(open, m.id, resumeSurveyId);
        if (recovery != null) {
          return _SurveySelection(recovery: recovery, openSurveys: open);
        }

        final id =
            resumeSurveyId ??
            await _db
                .into(_db.surveys)
                .insert(
                  SurveysCompanion.insert(
                    missionId: m.id,
                    startedAt: DateTime.now(),
                  ),
                );
        await (_db.update(_db.missions)..where((x) => x.id.equals(m.id))).write(
          const MissionsCompanion(status: Value('inProgress')),
        );
        return _SurveySelection(surveyId: id, created: resumeSurveyId == null);
      });

      if (selection.recovery != null) {
        await _cleanupStartup(
          device,
          detector,
          detectorStartAttempted,
          wakelockEnableAttempted,
        );
        _setRecoveryState(selection.openSurveys);
        return selection.recovery!;
      }

      createdSurveyId = selection.created ? selection.surveyId : null;
      _mission = m;
      _pkService = PkService.fromMission(m);
      _surveyId = selection.surveyId;
      _pendingId = null;
      _lastPkByType.clear();
      _collecting = true;
      state = SurveyState(
        recording: true,
        surveyId: _surveyId,
        recoveryStatus: SurveyRecoveryStatus.none,
      );
      _pos = device.getPositionStream().listen(
        _handlePosition,
        onError: (Object error, StackTrace stackTrace) =>
            _reportWriteFailure('flux GPS', error, stackTrace),
      );
      _timer = Timer.periodic(
        const Duration(seconds: 1),
        (_) => state = state.copyWith(
          elapsed: state.elapsed + const Duration(seconds: 1),
        ),
      );
      return SurveyStartResult.started;
    } catch (error, stackTrace) {
      _collecting = false;
      try {
        await _cleanupStartup(
          device,
          detector,
          detectorStartAttempted,
          wakelockEnableAttempted,
        );
      } finally {
        try {
          if (createdSurveyId != null) await _closeSurvey(createdSurveyId);
        } finally {
          _mission = null;
          _pkService = null;
          _surveyId = null;
          _pendingId = null;
          state = const SurveyState();
        }
      }
      Error.throwWithStackTrace(error, stackTrace);
    } finally {
      _starting = false;
      if (state.starting) state = state.copyWith(starting: false);
    }
  }

  Future<void> _cleanupStartup(
    SurveyDevice device,
    DefectDetector? detector,
    bool detectorStartAttempted,
    bool wakelockEnableAttempted,
  ) async {
    _collecting = false;
    _timer?.cancel();
    _timer = null;
    final tasks = <Future<void>>[];
    if (_pos case final subscription?) tasks.add(subscription.cancel());
    if (_det case final subscription?) tasks.add(subscription.cancel());
    if (detectorStartAttempted && detector != null) {
      tasks.add(detector.stop());
    }
    if (wakelockEnableAttempted) tasks.add(device.disableWakelock());
    try {
      await Future.wait(tasks);
    } finally {
      _pos = null;
      _det = null;
    }
  }

  Future<bool> closeInterruptedSurvey(int surveyId) async {
    if (_starting || state.recording) return false;
    final closed = await _closeSurvey(surveyId);
    _setRecoveryState(await _openSurveys());
    return closed;
  }

  Future<bool> _closeSurvey(int surveyId) async {
    final updated =
        await (_db.update(_db.surveys)
              ..where((s) => s.id.equals(surveyId) & s.endedAt.isNull()))
            .write(SurveysCompanion(endedAt: Value(DateTime.now())));
    return updated == 1;
  }

  Future<void> stop() async {
    final surveyId = _surveyId;
    if (!_collecting && surveyId == null) return;
    _collecting = false;
    _timer?.cancel();
    _timer = null;
    final pos = _pos;
    final det = _det;
    _pos = null;
    _det = null;
    final tasks = <Future<void>>[
      if (pos != null) pos.cancel(),
      if (det != null) det.cancel(),
      ref.read(detectorProvider).stop(),
      ref.read(surveyDeviceProvider).disableWakelock(),
    ];

    try {
      await Future.wait(tasks);
    } finally {
      try {
        if (surveyId != null) await _closeSurvey(surveyId);
      } finally {
        _mission = null;
        _pkService = null;
        _surveyId = null;
        _pendingId = null;
        _lastPkByType.clear();
        state = const SurveyState();
      }
    }
  }

  Future<void> _onPosition(Position p) async {
    final m = _mission, svc = _pkService, surveyId = _surveyId;
    if (!_collecting || m == null || svc == null || surveyId == null) return;
    final pk = svc.estimate(p.latitude, p.longitude);
    final seg = svc.segmentIndex(pk);

    await _db
        .into(_db.gpsPoints)
        .insert(
          GpsPointsCompanion.insert(
            missionId: m.id,
            surveyId: Value(surveyId),
            lat: p.latitude,
            lng: p.longitude,
            pk: pk,
            ts: DateTime.now(),
          ),
        );

    state = state.copyWith(
      pk: pk,
      segment: seg,
      speedKmh: max(0, p.speed * 3.6),
      gpsSnapshot: SurveyGpsSnapshot(
        latitude: p.latitude,
        longitude: p.longitude,
        timestamp: p.timestamp,
        accuracyMeters: p.accuracy,
        estimatedPk: pk,
      ),
    );
    if (seg + 1 > m.doneSegments) {
      await (_db.update(_db.missions)..where((x) => x.id.equals(m.id))).write(
        MissionsCompanion(doneSegments: Value(seg + 1)),
      );
      _mission = m.copyWith(doneSegments: seg + 1);
    }
  }

  Future<void> _handlePosition(Position position) async {
    try {
      await _onPosition(position);
    } catch (error, stackTrace) {
      _reportWriteFailure('point GPS', error, stackTrace);
    }
  }

  Future<void> _onDefect(DetectedDefect d) async {
    final pk = state.pk;
    final mission = _mission;
    final surveyId = _surveyId;
    if (!_collecting ||
        pk == null ||
        state.pending != null ||
        mission == null ||
        surveyId == null) {
      return;
    }
    final last = _lastPkByType[d.type];
    if (last != null && (pk - last).abs() < 20) return;

    final detectionId = await _db
        .into(_db.detections)
        .insert(
          DetectionsCompanion.insert(
            missionId: mission.id,
            surveyId: Value(surveyId),
            bboxJson: Value(
              jsonEncode({
                'x': d.box.left,
                'y': d.box.top,
                'width': d.box.width,
                'height': d.box.height,
              }),
            ),
            pk: pk,
            type: d.type.code,
            confidence: d.confidence,
            frameMs: state.elapsed.inMilliseconds,
            createdAt: DateTime.now(),
          ),
        );
    _lastPkByType[d.type] = pk;
    _pendingId = detectionId;
    state = state.copyWith(
      pending: d,
      detectionCount: state.detectionCount + 1,
    );
  }

  Future<void> _handleDefect(DetectedDefect defect) async {
    try {
      await _onDefect(defect);
    } catch (error, stackTrace) {
      _reportWriteFailure('détection IA', error, stackTrace);
    }
  }

  void _reportWriteFailure(
    String operation,
    Object error,
    StackTrace stackTrace,
  ) {
    FlutterError.reportError(
      FlutterErrorDetails(
        exception: error,
        stack: stackTrace,
        library: 'survey controller',
        context: ErrorDescription('while saving $operation'),
      ),
    );
  }

  Future<void> _setDetectionStatus(int id, String status) =>
      (_db.update(_db.detections)..where((x) => x.id.equals(id))).write(
        DetectionsCompanion(status: Value(status)),
      );

  /// BF05 : l'agent confirme -> anomalie créée (source IA, validée par l'agent).
  Future<void> confirm() async {
    final d = state.pending, id = _pendingId, m = _mission;
    final surveyId = _surveyId;
    if (!_collecting ||
        d == null ||
        id == null ||
        m == null ||
        surveyId == null) {
      return;
    }
    await _setDetectionStatus(id, 'confirmed');
    await _db
        .into(_db.anomalies)
        .insert(
          AnomaliesCompanion.insert(
            missionId: m.id,
            surveyId: Value(surveyId),
            segmentIndex: state.segment ?? 0,
            pk: state.pk ?? m.fromPk,
            type: d.type.code,
            source: 'ia',
            validatedBy: ref.read(sessionProvider) ?? '',
            createdAt: DateTime.now(),
          ),
        );
    _pendingId = null;
    state = state.copyWith(clearPending: true);
  }

  /// BF05 : l'agent rejette -> on garde la trace (sert à améliorer le modèle).
  Future<void> reject() async {
    final id = _pendingId;
    if (id == null) return;
    await _setDetectionStatus(id, 'rejected');
    _pendingId = null;
    state = state.copyWith(clearPending: true);
  }
}

class _SurveySelection {
  const _SurveySelection({
    this.surveyId,
    this.created = false,
    this.recovery,
    this.openSurveys = const [],
  });

  final int? surveyId;
  final bool created;
  final SurveyStartResult? recovery;
  final List<Survey> openSurveys;
}

final surveyProvider = NotifierProvider<SurveyController, SurveyState>(
  SurveyController.new,
);
