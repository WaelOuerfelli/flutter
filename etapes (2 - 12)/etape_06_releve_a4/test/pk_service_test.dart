import 'package:flutter_test/flutter_test.dart';
import 'package:tunrap_agent/features/survey/pk_service.dart';

void main() {
  final svc = PkService(
    fromPk: 0,
    toPk: 10000,
    startLat: 0,
    startLng: 0,
    endLat: 0.1,
    endLng: 0,
    totalSegments: 100,
  );

  test('PK au milieu du tronçon', () {
    expect(svc.estimate(0.05, 0), 5000);
    expect(svc.segmentIndex(5000), 50);
  });

  test('PK borné aux extrémités', () {
    expect(svc.estimate(-1, 0), 0);
    expect(svc.estimate(1, 0), 10000);
    expect(svc.segmentIndex(10000), 99);
  });
}
