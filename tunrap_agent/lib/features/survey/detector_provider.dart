import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'detector.dart';
import 'tflite_detector.dart';

/// `flutter run --dart-define=REAL_MODEL=true` pour utiliser le vrai modèle.
const _useRealModel = bool.fromEnvironment('REAL_MODEL');

final detectorProvider = Provider<DefectDetector>((ref) {
  final DefectDetector d = _useRealModel ? TfliteDetector() : MockDetector();
  ref.onDispose(d.stop);
  return d;
});
