import 'package:flutter_test/flutter_test.dart';
import 'package:tunrap_agent/features/survey/speed_stats.dart';

void main() {
  final s = SpeedStats([90, 60, 62, 65, 70, 71, 72, 75, 80, 85]);

  test('V85, moyenne, min et max', () {
    expect(s.n, 10);
    expect(s.v85, 85);
    expect(s.mean, 73);
    expect(s.min, 60);
    expect(s.max, 90);
  });

  test('histogramme par classes de 10 km/h', () {
    final h = s.histogram();
    expect(h.reduce((a, b) => a + b), 10);
    expect(h[2], 3); // 60, 62, 65
    expect(h[3], 4); // 70, 71, 72, 75 (classe 70-80)
    expect(h[4], 2); // 80, 85
    expect(h[5], 1); // 90
  });

  test('liste vide', () {
    final e = SpeedStats([]);
    expect(e.v85, 0);
    expect(e.mean, 0);
  });
}
