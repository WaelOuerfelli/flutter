import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/app_database.dart';
import '../../core/db/providers.dart';
import 'work_proof_repository.dart';

final workProofRepositoryProvider = Provider<WorkProofRepository>((ref) {
  return WorkProofRepository(ref.watch(databaseProvider));
});

final workProofsProvider = StreamProvider<List<WorkProof>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.select(db.workProofs).watch();
});

final workProofProvider = StreamProvider.family<WorkProof, String>((ref, id) {
  final db = ref.watch(databaseProvider);
  return (db.select(
    db.workProofs,
  )..where((w) => w.id.equals(id))).watchSingle();
});
