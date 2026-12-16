import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/db/app_database.dart';
import '../../core/db/providers.dart';

final workProofsProvider = StreamProvider<List<WorkProof>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.select(db.workProofs).watch();
});

final workProofProvider = StreamProvider.family<WorkProof, String>((ref, id) {
  final db = ref.watch(databaseProvider);
  return (db.select(db.workProofs)..where((w) => w.id.equals(id))).watchSingle();
});
