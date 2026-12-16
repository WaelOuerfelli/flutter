import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'detector.dart';

/// Étape 6 : détecteur simulé. L'étape 11 remplace ce fichier pour brancher le vrai modèle.
final detectorProvider = Provider<DefectDetector>((ref) {
  final d = MockDetector();
  ref.onDispose(d.stop);
  return d;
});
