import 'dart:io';
import 'package:flutter_map/flutter_map.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import '../../core/utils/geo.dart';

/// Télécharge les tuiles d'une zone dans <documents>/tiles/{z}/{x}/{y}.png
/// pour un affichage hors-ligne (flutter_map + FileTileProvider).
class TileDownloader {
  TileDownloader({
    // À remplacer par le serveur de tuiles de l'équipe (Lot 2) pour la production.
    this.urlTemplate = 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
  });

  final String urlTemplate;

  static Future<Directory> tilesDir() async {
    final docs = await getApplicationDocumentsDirectory();
    return Directory(p.join(docs.path, 'tiles'));
  }

  /// Émet la progression de 0.0 à 1.0.
  Stream<double> download(LatLngBounds bounds,
      {int minZoom = 10, int maxZoom = 13, double padding = 0.03}) async* {
    final north = bounds.north + padding;
    final south = bounds.south - padding;
    final west = bounds.west - padding;
    final east = bounds.east + padding;

    final jobs = <(int, int, int)>[];
    for (var z = minZoom; z <= maxZoom; z++) {
      final x0 = lonToTileX(west, z), x1 = lonToTileX(east, z);
      final y0 = latToTileY(north, z), y1 = latToTileY(south, z);
      for (var x = x0; x <= x1; x++) {
        for (var y = y0; y <= y1; y++) {
          jobs.add((z, x, y));
        }
      }
    }

    final dir = await tilesDir();
    final client = http.Client();
    try {
      var done = 0;
      for (final (z, x, y) in jobs) {
        final file = File(p.join(dir.path, '$z', '$x', '$y.png'));
        if (!await file.exists()) {
          final url = urlTemplate
              .replaceAll('{z}', '$z')
              .replaceAll('{x}', '$x')
              .replaceAll('{y}', '$y');
          final res = await client.get(Uri.parse(url), headers: {
            'User-Agent': 'TunRAP-Lite-ISAMM/0.1 (projet universitaire)',
          });
          if (res.statusCode != 200) {
            throw HttpException('Tuile $z/$x/$y : HTTP ${res.statusCode}');
          }
          await file.create(recursive: true);
          await file.writeAsBytes(res.bodyBytes);
        }
        done++;
        yield done / jobs.length;
      }
    } finally {
      client.close();
    }
  }
}
