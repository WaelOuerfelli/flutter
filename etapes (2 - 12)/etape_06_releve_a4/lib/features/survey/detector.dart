import 'dart:async';
import 'dart:math';
import 'dart:ui' show Rect;
import 'package:camera/camera.dart';
import '../../core/domain/anomaly_type.dart';

/// Un défaut proposé par l'IA. [box] est normalisé (0..1) dans l'image affichée.
class DetectedDefect {
  const DetectedDefect({
    required this.type,
    required this.confidence,
    required this.box,
  });
  final AnomalyType type;
  final double confidence;
  final Rect box;
}

/// Contrat entre l'app (Lot 1) et le modèle (Lot 5).
abstract class DefectDetector {
  Stream<DetectedDefect> get stream;

  /// [camera] sert au vrai modèle (flux d'images). Le mock l'ignore.
  Future<void> start(CameraController? camera);
  Future<void> stop();
}

/// Simule des détections toutes les 8 secondes (pour développer sans modèle).
class MockDetector implements DefectDetector {
  final _rnd = Random();
  final _out = StreamController<DetectedDefect>.broadcast();
  Timer? _timer;

  @override
  Stream<DetectedDefect> get stream => _out.stream;

  @override
  Future<void> start(CameraController? camera) async {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 8), (_) {
      _out.add(DetectedDefect(
        type: AnomalyType.values[_rnd.nextInt(AnomalyType.values.length)],
        confidence: 0.75 + _rnd.nextDouble() * 0.2,
        box: const Rect.fromLTWH(0.52, 0.38, 0.22, 0.16),
      ));
    });
  }

  @override
  Future<void> stop() async => _timer?.cancel();
}
