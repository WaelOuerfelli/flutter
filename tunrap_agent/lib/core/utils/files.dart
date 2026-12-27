import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

/// Copie [srcPath] dans le dossier `documents/[subdir]/` et renvoie le nouveau chemin.
Future<String> copyToAppDir(String srcPath, String subdir) async {
  final docs = await getApplicationDocumentsDirectory();
  final dest = p.join(
    docs.path,
    subdir,
    '${const Uuid().v4()}${p.extension(srcPath)}',
  );
  await Directory(p.dirname(dest)).create(recursive: true);
  final destination = File(dest);
  try {
    await File(srcPath).copy(dest);
  } catch (error, stackTrace) {
    try {
      if (await destination.exists()) await destination.delete();
    } catch (cleanupError, cleanupStackTrace) {
      _reportFileError(
        cleanupError,
        cleanupStackTrace,
        'while removing an incomplete photo copy',
      );
    }
    Error.throwWithStackTrace(error, stackTrace);
  }
  return dest;
}

/// Supprime uniquement les copies dont l'enregistrement en base a échoué.
Future<bool> removeUncommittedPhotoFiles(Iterable<String> paths) async {
  var cleanupFailed = false;
  for (final path in paths) {
    try {
      final file = File(path);
      if (await file.exists()) await file.delete();
    } catch (error, stackTrace) {
      cleanupFailed = true;
      _reportFileError(error, stackTrace, 'while cleaning up $path');
    }
  }
  return cleanupFailed;
}

void _reportFileError(Object error, StackTrace stackTrace, String context) {
  FlutterError.reportError(
    FlutterErrorDetails(
      exception: error,
      stack: stackTrace,
      library: 'photo storage',
      context: ErrorDescription(context),
    ),
  );
}
