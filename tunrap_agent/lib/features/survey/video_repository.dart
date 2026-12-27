import 'dart:convert';
import 'dart:io';

import 'package:camera/camera.dart' show XFile;
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

import '../../core/db/app_database.dart';
import '../../core/db/providers.dart';
import '../../core/utils/files.dart';
import '../sync/sync_queue_repository.dart';

class VideoRepository {
  VideoRepository(this._db);

  final AppDatabase _db;

  /// Copies and queues a recording before removing its temporary source.
  Future<void> saveRecording({
    required String missionId,
    required int surveyLocalId,
    required XFile file,
  }) async {
    final source = File(file.path);

    String? copiedPath;
    try {
      copiedPath = await copyToAppDir(file.path, 'videos');
      final size = await File(copiedPath).length();
      await SyncQueueRepository(_db).enqueueVideo(
        missionId: missionId,
        missionLocalId: missionId,
        surveyLocalId: surveyLocalId,
        totalBytes: size,
        detail: p.basename(copiedPath),
        filePath: copiedPath,
        sourceSnapshotJson: jsonEncode({
          'version': 1,
          'sources': {
            'surveys': [surveyLocalId],
          },
        }),
      );
    } catch (error, stackTrace) {
      if (copiedPath != null) {
        await removeUncommittedPhotoFiles([copiedPath]);
      }
      Error.throwWithStackTrace(error, stackTrace);
    }

    try {
      if (await source.exists()) await source.delete();
    } catch (error, stackTrace) {
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'video repository',
          context: ErrorDescription(
            'while removing the source after the video was safely queued',
          ),
        ),
      );
    }
  }
}

final videoRepositoryProvider = Provider<VideoRepository>(
  (ref) => VideoRepository(ref.watch(databaseProvider)),
);
