import 'dart:io';
import 'package:camera/camera.dart' show XFile;
import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import '../../core/db/app_database.dart';
import '../../core/db/providers.dart';

class VideoRepository {
  VideoRepository(this._db);
  final AppDatabase _db;

  /// Copie la vidéo dans le stockage de l'app et l'ajoute à la file d'envoi.
  Future<void> saveRecording(String missionId, XFile file) async {
    final docs = await getApplicationDocumentsDirectory();
    final dest = p.join(docs.path, 'videos',
        '${missionId}_${DateTime.now().millisecondsSinceEpoch}.mp4');
    await Directory(p.dirname(dest)).create(recursive: true);
    await File(file.path).copy(dest);
    await File(file.path).delete();
    final size = await File(dest).length();
    await _db.into(_db.syncItems).insert(SyncItemsCompanion.insert(
          missionId: missionId,
          kind: 'video',
          totalBytes: size,
          detail: Value(p.basename(dest)),
          filePath: Value(dest),
        ));
  }
}

final videoRepositoryProvider =
    Provider<VideoRepository>((ref) => VideoRepository(ref.watch(databaseProvider)));
