import 'dart:async';
import 'dart:math';
import 'package:camera/camera.dart';
import 'package:drift/drift.dart' show Value;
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

class SurveyController extends Notifier<SurveyState> {
  StreamSubscription<Position>? _pos;
  StreamSubscription<DetectedDefect>? _det;
  Timer? _timer;
  Mission? _mission;
  PkService? _pkService;
  int? _pendingId;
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

  /// Démarre le suivi GPS, le chrono et le détecteur. false si la localisation est refusée.
  Future<bool> start(Mission m, CameraController? cam) async {
    var perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied) {
      perm = await Geolocator.requestPermission();
    }
    if (perm == LocationPermission.denied ||
        perm == LocationPermission.deniedForever) {
      return false;
    }

    _mission = m;
    _pkService = PkService.fromMission(m);
    _lastPkByType.clear();
    state = const SurveyState(recording: true);
    await WakelockPlus.enable();

    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => state =
          state.copyWith(elapsed: state.elapsed + const Duration(seconds: 1)),
    );
    _pos = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.best, distanceFilter: 5),
    ).listen(_onPosition);

    final detector = ref.read(detectorProvider);
    _det = detector.stream.listen(_onDefect);
    await detector.start(cam);

    await (_db.update(_db.missions)..where((x) => x.id.equals(m.id)))
        .write(const MissionsCompanion(status: Value('inProgress')));
    return true;
  }

  Future<void> stop() async {
    _cancelAll();
    await ref.read(detectorProvider).stop();
    await WakelockPlus.disable();
    state = state.copyWith(recording: false, clearPending: true);
  }

  Future<void> _onPosition(Position p) async {
    final m = _mission, svc = _pkService;
    if (m == null || svc == null) return;
    final pk = svc.estimate(p.latitude, p.longitude);
    final seg = svc.segmentIndex(pk);
    state = state.copyWith(pk: pk, segment: seg, speedKmh: max(0, p.speed * 3.6));

    await _db.into(_db.gpsPoints).insert(GpsPointsCompanion.insert(
          missionId: m.id,
          lat: p.latitude,
          lng: p.longitude,
          pk: pk,
          ts: DateTime.now(),
        ));

    // Avancement : un segment est "relevé" quand on l'a atteint.
    if (seg + 1 > m.doneSegments) {
      _mission = m.copyWith(doneSegments: seg + 1);
      await (_db.update(_db.missions)..where((x) => x.id.equals(m.id)))
          .write(MissionsCompanion(doneSegments: Value(seg + 1)));
    }
  }

  Future<void> _onDefect(DetectedDefect d) async {
    final pk = state.pk;
    if (pk == null || state.pending != null || _mission == null) return;
    final last = _lastPkByType[d.type];
    if (last != null && (pk - last).abs() < 20) return; // anti-doublon (20 m)
    _lastPkByType[d.type] = pk;

    _pendingId = await _db.into(_db.detections).insert(
          DetectionsCompanion.insert(
            missionId: _mission!.id,
            pk: pk,
            type: d.type.code,
            confidence: d.confidence,
            frameMs: state.elapsed.inMilliseconds,
            createdAt: DateTime.now(),
          ),
        );
    state = state.copyWith(
        pending: d, detectionCount: state.detectionCount + 1);
  }

  Future<void> _setDetectionStatus(int id, String status) =>
      (_db.update(_db.detections)..where((x) => x.id.equals(id)))
          .write(DetectionsCompanion(status: Value(status)));

  /// BF05 : l'agent confirme -> anomalie créée (source IA, validée par l'agent).
  Future<void> confirm() async {
    final d = state.pending, id = _pendingId, m = _mission;
    if (d == null || id == null || m == null) return;
    await _setDetectionStatus(id, 'confirmed');
    await _db.into(_db.anomalies).insert(AnomaliesCompanion.insert(
          missionId: m.id,
          segmentIndex: state.segment ?? 0,
          pk: state.pk ?? m.fromPk,
          type: d.type.code,
          source: 'ia',
          validatedBy: ref.read(sessionProvider) ?? '',
          createdAt: DateTime.now(),
        ));
    state = state.copyWith(clearPending: true);
  }

  /// BF05 : l'agent rejette -> on garde la trace (sert à améliorer le modèle).
  Future<void> reject() async {
    final id = _pendingId;
    if (id == null) return;
    await _setDetectionStatus(id, 'rejected');
    state = state.copyWith(clearPending: true);
  }
}

final surveyProvider =
    NotifierProvider<SurveyController, SurveyState>(SurveyController.new);
