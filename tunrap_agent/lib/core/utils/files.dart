import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Copie [srcPath] dans le dossier `documents/[subdir]/` et renvoie le nouveau chemin.
Future<String> copyToAppDir(String srcPath, String subdir) async {
  final docs = await getApplicationDocumentsDirectory();
  final dest = p.join(
      docs.path, subdir, '${DateTime.now().microsecondsSinceEpoch}${p.extension(srcPath)}');
  await Directory(p.dirname(dest)).create(recursive: true);
  await File(srcPath).copy(dest);
  return dest;
}
