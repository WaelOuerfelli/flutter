import '../../core/db/app_database.dart';

/// Calcule le PK (en mètres) et l'indice de segment (100 m) à partir de la position GPS.
/// Version démo : projection sur la droite départ -> arrivée.
class PkService {
  PkService({
    required this.fromPk,
    required this.toPk,
    required this.startLat,
    required this.startLng,
    required this.endLat,
    required this.endLng,
    required this.totalSegments,
  });

  factory PkService.fromMission(Mission m) => PkService(
        fromPk: m.fromPk,
        toPk: m.toPk,
        startLat: m.startLat,
        startLng: m.startLng,
        endLat: m.endLat,
        endLng: m.endLng,
        totalSegments: m.totalSegments,
      );

  final int fromPk, toPk, totalSegments;
  final double startLat, startLng, endLat, endLng;

  int estimate(double lat, double lng) {
    final dx = endLng - startLng, dy = endLat - startLat;
    final len2 = dx * dx + dy * dy;
    if (len2 == 0) return fromPk;
    final t =
        (((lng - startLng) * dx + (lat - startLat) * dy) / len2).clamp(0.0, 1.0);
    return (fromPk + t * (toPk - fromPk)).round();
  }

  int segmentIndex(int pk) =>
      ((pk - fromPk) ~/ 100).clamp(0, totalSegments - 1);
}
