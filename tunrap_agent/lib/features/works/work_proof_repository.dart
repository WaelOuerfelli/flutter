import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../core/db/app_database.dart';
import 'work_proof_checklist.dart';

class WorkProofNotFoundException implements Exception {
  const WorkProofNotFoundException();
}

class WorkProofNotEditableException implements Exception {
  const WorkProofNotEditableException();
}

class WorkProofAfterPhotoMissingException implements Exception {
  const WorkProofAfterPhotoMissingException();
}

class WorkProofLocationUnavailableException implements Exception {
  const WorkProofLocationUnavailableException();
}

class WorkProofRepository {
  WorkProofRepository(this._db);

  final AppDatabase _db;
  static final _mutexes = Expando<_WorkProofMutex>('work proof repository');

  _WorkProofMutex get _mutex => _mutexes[_db] ??= _WorkProofMutex();

  Future<void> toggleChecklistItem(String proofId, String code) =>
      _mutex.protect(() async {
        await _db.transaction(() async {
          final proof = await _getProof(proofId);
          _ensureEditable(proof);
          final requiredCodes = decodeWorkProofChecklist(proof.requiredJson)
              .map((item) => item.code)
              .toSet();
          if (!requiredCodes.contains(code)) {
            throw ArgumentError.value(
              code,
              'code',
              'Not in this proof checklist.',
            );
          }
          final checked = (jsonDecode(proof.checklistJson) as List<dynamic>)
              .cast<String>()
              .toSet();
          if (!checked.add(code)) checked.remove(code);
          final updated =
              await (_db.update(
                _db.workProofs,
              )..where((row) => row.id.equals(proofId))).write(
                WorkProofsCompanion(
                  checklistJson: Value(jsonEncode(checked.toList())),
                ),
              );
          if (updated != 1) throw const WorkProofNotFoundException();
        });
      });

  /// Stores a newly copied photo; the caller owns cleanup if this write fails.
  Future<int> addAfterPhoto({
    required String proofId,
    required String localPath,
    required int sizeBytes,
    required DateTime takenAt,
    String? contentType,
  }) => _mutex.protect(() async {
    if (!await File(localPath).exists()) {
      throw const WorkProofAfterPhotoMissingException();
    }
    return _db.transaction(() async {
      final proof = await _getProof(proofId);
      _ensureEditable(proof);
      final photoId = await _db
          .into(_db.photos)
          .insert(
            PhotosCompanion.insert(
              localPath: localPath,
              contentType: Value(contentType),
              sizeBytes: Value(sizeBytes),
              takenAt: Value(takenAt),
              stage: const Value('after'),
            ),
          );
      await _db
          .into(_db.proofPhotos)
          .insert(
            ProofPhotosCompanion.insert(workProofId: proofId, photoId: photoId),
          );
      final updated =
          await (_db.update(_db.workProofs)
                ..where((row) => row.id.equals(proofId)))
              .write(WorkProofsCompanion(afterPhotoPath: Value(localPath)));
      if (updated != 1) throw const WorkProofNotFoundException();
      return photoId;
    });
  });

  /// Returns false for an already prepared or sent proof; never changes its UUID.
  Future<bool> markReady(
    String proofId, {
    DateTime? submittedAt,
    double? latitude,
    double? longitude,
  }) => _mutex.protect(() async {
    return _db.transaction(() async {
      final proof = await _getProof(proofId);
      if (proof.status == 'ready' || proof.status == 'sent') return false;
      _ensureEditable(proof);
      if ((latitude == null) != (longitude == null)) {
        throw const WorkProofLocationUnavailableException();
      }

      final path = proof.afterPhotoPath;
      if (path == null || !await File(path).exists()) {
        throw const WorkProofAfterPhotoMissingException();
      }

      final updated =
          await (_db.update(
            _db.workProofs,
          )..where((row) => row.id.equals(proofId))).write(
            WorkProofsCompanion(
              clientProofUuid: Value(
                proof.clientProofUuid ?? const Uuid().v4(),
              ),
              submittedAt: submittedAt == null
                  ? const Value.absent()
                  : Value(submittedAt),
              latitude: latitude == null
                  ? const Value.absent()
                  : Value(latitude),
              longitude: longitude == null
                  ? const Value.absent()
                  : Value(longitude),
              status: const Value('ready'),
            ),
          );
      if (updated != 1) throw const WorkProofNotFoundException();
      return true;
    });
  });

  Future<WorkProof> _getProof(String proofId) async {
    final proof = await (_db.select(
      _db.workProofs,
    )..where((row) => row.id.equals(proofId))).getSingleOrNull();
    if (proof == null) throw const WorkProofNotFoundException();
    return proof;
  }

  void _ensureEditable(WorkProof proof) {
    if (proof.status != 'toVerify') {
      throw const WorkProofNotEditableException();
    }
  }
}

class _WorkProofMutex {
  Future<void> _tail = Future<void>.value();

  Future<T> protect<T>(Future<T> Function() action) {
    final result = Completer<T>();
    final release = Completer<void>();
    final previous = _tail;
    _tail = release.future;

    () async {
      await previous;
      try {
        result.complete(await action());
      } catch (error, stackTrace) {
        result.completeError(error, stackTrace);
      } finally {
        release.complete();
      }
    }();
    return result.future;
  }
}
