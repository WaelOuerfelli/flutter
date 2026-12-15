import 'dart:math';
import 'package:latlong2/latlong.dart';
import '../db/app_database.dart';

/// Géométrie de DÉMO : droite départ -> arrivée.
/// Le Lot 2 fournira la vraie géométrie de la route (PostGIS).
List<LatLng> routePoints(Mission m, {int steps = 24}) => [
      for (var i = 0; i <= steps; i++)
        LatLng(
          m.startLat + (m.endLat - m.startLat) * i / steps,
          m.startLng + (m.endLng - m.startLng) * i / steps,
        ),
    ];

/// Conversion lon/lat -> indices de tuile (schéma Web Mercator / OSM).
int lonToTileX(double lon, int z) => ((lon + 180) / 360 * (1 << z)).floor();

int latToTileY(double lat, int z) {
  final r = lat * pi / 180;
  return ((1 - log(tan(r) + 1 / cos(r)) / pi) / 2 * (1 << z)).floor();
}
