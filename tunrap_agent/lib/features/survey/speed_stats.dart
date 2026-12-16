/// Statistiques de vitesse (BF07). Fonctions pures, faciles à tester.
class SpeedStats {
  SpeedStats(List<double> speeds) : values = ([...speeds]..sort());

  final List<double> values; // triées

  int get n => values.length;
  double get min => n == 0 ? 0 : values.first;
  double get max => n == 0 ? 0 : values.last;
  double get mean => n == 0 ? 0 : values.reduce((a, b) => a + b) / n;

  /// 85e percentile : rang ⌈0,85 × n⌉ (calcul en entiers pour éviter les erreurs de flottants).
  double get v85 => n == 0 ? 0 : values[(n * 85 + 99) ~/ 100 - 1];

  /// Effectifs par classe de [step] km/h à partir de [start]. La dernière classe est ouverte (110+).
  List<int> histogram({int start = 40, int step = 10, int bins = 8}) {
    final out = List<int>.filled(bins, 0);
    for (final v in values) {
      final i = ((v - start) / step).floor().clamp(0, bins - 1);
      out[i]++;
    }
    return out;
  }
}
