import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' show Rect;
import 'package:camera/camera.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import '../../core/domain/anomaly_type.dart';
import 'detector.dart';

/// Détecteur réel : flux caméra -> modèle TFLite (Lot 5) -> DetectedDefect.
/// Hypothèses de format : voir README de l'étape 11.
class TfliteDetector implements DefectDetector {
  TfliteDetector({
    this.modelAsset = 'assets/models/defects.tflite',
    this.inputSize = 320,
    this.threshold = 0.5,
  });

  final String modelAsset;
  final int inputSize;
  final double threshold;

  Interpreter? _interp;
  List<int> _outShape = const [];
  CameraController? _cam;
  final _out = StreamController<DetectedDefect>.broadcast();
  bool _busy = false;
  DateTime _last = DateTime.fromMillisecondsSinceEpoch(0);

  @override
  Stream<DetectedDefect> get stream => _out.stream;

  @override
  Future<void> start(CameraController? camera) async {
    _interp ??= await Interpreter.fromAsset(
      modelAsset,
      options: InterpreterOptions()..threads = 2,
    );
    _outShape = _interp!.getOutputTensor(0).shape; // [1, 4 + nc, N]
    _cam = camera;
    await camera?.startImageStream(_onFrame);
  }

  @override
  Future<void> stop() async {
    final cam = _cam;
    _cam = null;
    if (cam != null && cam.value.isStreamingImages) {
      await cam.stopImageStream();
    }
  }

  Future<void> _onFrame(CameraImage img) async {
    final now = DateTime.now();
    if (_busy || now.difference(_last).inMilliseconds < 300) return; // ~3 images/s
    _busy = true;
    _last = now;
    try {
      final input = _toInput(img);
      final channels = _outShape[1], n = _outShape[2];
      final output = List.generate(
          1, (_) => List.generate(channels, (_) => List.filled(n, 0.0)));
      _interp!.run(input.reshape([1, inputSize, inputSize, 3]), output);
      final best = _decode(output[0], channels - 4, n);
      if (best != null) _out.add(best);
    } catch (_) {
      // une image ratée n'est pas grave : on passe à la suivante
    } finally {
      _busy = false;
    }
  }

  /// YUV420 (Android, capteur à 90°) -> image droite redimensionnée, RGB float32 0..1.
  Float32List _toInput(CameraImage img) {
    final size = inputSize;
    final out = Float32List(size * size * 3);
    final yP = img.planes[0], uP = img.planes[1], vP = img.planes[2];
    final wR = img.width, hR = img.height; // image brute (paysage)
    final uvStride = uP.bytesPerRow;
    final uvPix = uP.bytesPerPixel ?? 1;
    var k = 0;
    for (var oy = 0; oy < size; oy++) {
      final yu = oy * wR ~/ size; // hauteur de l'image droite = wR
      for (var ox = 0; ox < size; ox++) {
        final xu = ox * hR ~/ size; // largeur de l'image droite = hR
        final xr = yu; // rotation de 90° vers l'image brute
        final yr = hR - 1 - xu;
        final yv = yP.bytes[yr * yP.bytesPerRow + xr];
        final uvIdx = (yr ~/ 2) * uvStride + (xr ~/ 2) * uvPix;
        final u = uP.bytes[uvIdx] - 128;
        final v = vP.bytes[uvIdx] - 128;
        out[k++] = (yv + 1.402 * v).clamp(0, 255) / 255;
        out[k++] = (yv - 0.344136 * u - 0.714136 * v).clamp(0, 255) / 255;
        out[k++] = (yv + 1.772 * u).clamp(0, 255) / 255;
      }
    }
    return out;
  }

  /// Garde la meilleure détection de l'image (l'UI traite un défaut à la fois).
  DetectedDefect? _decode(List<List<double>> o, int nc, int n) {
    double bestScore = threshold;
    int bestI = -1, bestC = -1;
    for (var i = 0; i < n; i++) {
      for (var c = 0; c < nc; c++) {
        final s = o[4 + c][i];
        if (s > bestScore) {
          bestScore = s;
          bestI = i;
          bestC = c;
        }
      }
    }
    if (bestI < 0 || bestC >= AnomalyType.values.length) return null;

    var cx = o[0][bestI], cy = o[1][bestI], w = o[2][bestI], h = o[3][bestI];
    if (cx > 1.5 || cy > 1.5) {
      // boîtes en pixels -> normalisation
      cx /= inputSize;
      cy /= inputSize;
      w /= inputSize;
      h /= inputSize;
    }
    return DetectedDefect(
      type: AnomalyType.values[bestC],
      confidence: bestScore,
      box: Rect.fromLTWH(
        (cx - w / 2).clamp(0.0, 1.0),
        (cy - h / 2).clamp(0.0, 1.0),
        w.clamp(0.0, 1.0),
        h.clamp(0.0, 1.0),
      ),
    );
  }
}
