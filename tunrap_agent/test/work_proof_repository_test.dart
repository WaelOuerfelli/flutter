import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tunrap_agent/core/db/app_database.dart';
import 'package:tunrap_agent/features/works/work_proof_repository.dart';
import 'package:tunrap_agent/features/sync/mock_transport.dart';
import 'package:tunrap_agent/features/sync/sync_service.dart';

void main() {
  late Directory tempDirectory;
  late AppDatabase db;
  late WorkProofRepository repository;

  setUp(() async {
    tempDirectory = await Directory.systemTemp.createTemp('work-proof-test-');
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await db.customSelect('SELECT 1').getSingle();
    repository = WorkProofRepository(db);
    await _insertProof(db);
  });

  tearDown(() async {
    await db.close();
    if (await tempDirectory.exists()) {
      await tempDirectory.delete(recursive: true);
    }
  });

  test(
    'first ready transition creates and preserves one client UUID',
    () async {
      final photo = await _createPhotoFile(tempDirectory);
      await _setAfterPhotoPath(db, photo.path);
      await (db.update(
        db.workProofs,
      )..where((row) => row.id.equals('proof-1'))).write(
        const WorkProofsCompanion(
          proofRequestServerId: Value('request-1'),
          serverProofStatus: Value('server-reviewing'),
        ),
      );

      expect(await repository.markReady('proof-1'), isTrue);
      final prepared = await _getProof(db);
      final uuid = prepared.clientProofUuid;
      expect(uuid, isNotNull);
      expect(uuid, isNotEmpty);
      expect(prepared.status, 'ready');
      expect(prepared.proofRequestServerId, 'request-1');
      expect(prepared.serverProofStatus, 'server-reviewing');
      expect(prepared.submittedAt, isNull);

      expect(await repository.markReady('proof-1'), isFalse);
      expect((await _getProof(db)).clientProofUuid, uuid);
    },
  );

  test('checklist edits remain local and are rejected after ready', () async {
    final photo = await _createPhotoFile(tempDirectory);
    await _setAfterPhotoPath(db, photo.path);
    await repository.toggleChecklistItem('proof-1', 'after');
    expect((await _getProof(db)).checklistJson, '["after"]');
    await repository.markReady('proof-1');

    await expectLater(
      repository.toggleChecklistItem('proof-1', 'before'),
      throwsA(isA<WorkProofNotEditableException>()),
    );
    expect((await _getProof(db)).checklistJson, '["after"]');
  });

  test('keeps an existing client UUID when preparing the proof', () async {
    final photo = await _createPhotoFile(tempDirectory);
    await _setAfterPhotoPath(db, photo.path);
    await (db.update(
      db.workProofs,
    )..where((row) => row.id.equals('proof-1'))).write(
      const WorkProofsCompanion(clientProofUuid: Value('stable-uuid')),
    );

    await repository.markReady('proof-1');

    final proof = await _getProof(db);
    expect(proof.status, 'ready');
    expect(proof.clientProofUuid, 'stable-uuid');
  });

  test('concurrent ready submissions transition once', () async {
    final photo = await _createPhotoFile(tempDirectory);
    await _setAfterPhotoPath(db, photo.path);

    final results = await Future.wait([
      repository.markReady('proof-1'),
      repository.markReady('proof-1'),
    ]);

    expect(results.where((changed) => changed), hasLength(1));
    expect((await _getProof(db)).status, 'ready');
    expect((await _getProof(db)).clientProofUuid, isNotNull);
  });

  test('photo path must exist before a proof can become ready', () async {
    final missing = File('${tempDirectory.path}\\missing-after.jpg');
    await _setAfterPhotoPath(db, missing.path);

    await expectLater(
      repository.markReady('proof-1'),
      throwsA(isA<WorkProofAfterPhotoMissingException>()),
    );
    final proof = await _getProof(db);
    expect(proof.status, 'toVerify');
    expect(proof.clientProofUuid, isNull);
  });

  test('missing after-photo path prevents readiness as well', () async {
    await expectLater(
      repository.markReady('proof-1'),
      throwsA(isA<WorkProofAfterPhotoMissingException>()),
    );
    expect((await _getProof(db)).status, 'toVerify');
    expect((await _getProof(db)).clientProofUuid, isNull);
  });

  test(
    'adds a photo without removing prior proof-photo associations',
    () async {
      final oldFile = await _createPhotoFile(tempDirectory, 'old.jpg');
      final oldPhotoId = await db
          .into(db.photos)
          .insert(PhotosCompanion.insert(localPath: oldFile.path));
      await db
          .into(db.proofPhotos)
          .insert(
            ProofPhotosCompanion.insert(
              workProofId: 'proof-1',
              photoId: oldPhotoId,
            ),
          );
      final newFile = await _createPhotoFile(tempDirectory, 'new.jpg');

      final newPhotoId = await repository.addAfterPhoto(
        proofId: 'proof-1',
        localPath: newFile.path,
        sizeBytes: await newFile.length(),
        takenAt: DateTime.utc(2026, 12, 27),
        contentType: 'image/jpeg',
      );

      final proof = await _getProof(db);
      final links = await db.select(db.proofPhotos).get();
      expect(proof.afterPhotoPath, newFile.path);
      expect(links.map((link) => link.photoId).toSet(), {
        oldPhotoId,
        newPhotoId,
      });
      expect(await db.select(db.photos).get(), hasLength(2));
    },
  );

  test('rolls back photo rows when relation insertion fails', () async {
    final newFile = await _createPhotoFile(tempDirectory, 'rollback.jpg');
    await db.customStatement('''
      CREATE TRIGGER reject_work_proof_photo
      BEFORE INSERT ON proof_photos
      BEGIN
        SELECT RAISE(ABORT, 'simulated relation failure');
      END
    ''');

    await expectLater(
      repository.addAfterPhoto(
        proofId: 'proof-1',
        localPath: newFile.path,
        sizeBytes: await newFile.length(),
        takenAt: DateTime.now(),
      ),
      throwsA(anything),
    );
    expect((await _getProof(db)).afterPhotoPath, isNull);
    expect(await db.select(db.photos).get(), isEmpty);
    expect(await db.select(db.proofPhotos).get(), isEmpty);
    expect(await newFile.exists(), isTrue);
  });

  test(
    'does not partially prepare a proof when the status update fails',
    () async {
      final photo = await _createPhotoFile(tempDirectory);
      await _setAfterPhotoPath(db, photo.path);
      await db.customStatement('''
      CREATE TRIGGER reject_work_proof_ready
      BEFORE UPDATE OF status ON work_proofs
      WHEN NEW.status = 'ready'
      BEGIN
        SELECT RAISE(ABORT, 'simulated proof update failure');
      END
    ''');

      await expectLater(repository.markReady('proof-1'), throwsA(anything));

      final proof = await _getProof(db);
      expect(proof.status, 'toVerify');
      expect(proof.clientProofUuid, isNull);
    },
  );

  test('invalid copied path is not written to Drift', () async {
    await expectLater(
      repository.addAfterPhoto(
        proofId: 'proof-1',
        localPath: '${tempDirectory.path}\\not-copied.jpg',
        sizeBytes: 10,
        takenAt: DateTime.now(),
      ),
      throwsA(isA<WorkProofAfterPhotoMissingException>()),
    );
    expect((await _getProof(db)).afterPhotoPath, isNull);
    expect(await db.select(db.photos).get(), isEmpty);
    expect(await db.select(db.proofPhotos).get(), isEmpty);
  });

  test('UUID survives closing and reopening the local database', () async {
    await db.close();
    final file = File('${tempDirectory.path}\\proofs.sqlite');
    db = AppDatabase.forTesting(
      NativeDatabase(
        file,
        setup: (database) => database.execute('PRAGMA foreign_keys = ON'),
      ),
    );
    await db.customSelect('SELECT 1').getSingle();
    await _insertProof(db);
    repository = WorkProofRepository(db);
    final photo = await _createPhotoFile(tempDirectory);
    await _setAfterPhotoPath(db, photo.path);
    await repository.markReady('proof-1');
    final uuid = (await _getProof(db)).clientProofUuid;

    await db.close();
    db = AppDatabase.forTesting(
      NativeDatabase(
        file,
        setup: (database) => database.execute('PRAGMA foreign_keys = ON'),
      ),
    );
    await db.customSelect('SELECT 1').getSingle();
    repository = WorkProofRepository(db);

    expect((await _getProof(db)).clientProofUuid, uuid);
    expect(await repository.markReady('proof-1'), isFalse);
    expect((await _getProof(db)).clientProofUuid, uuid);
  });

  test('existing sync flow transitions a prepared proof to sent', () async {
    final photo = await _createPhotoFile(tempDirectory);
    await _setAfterPhotoPath(db, photo.path);
    await repository.markReady('proof-1');
    final uuid = (await _getProof(db)).clientProofUuid;
    final sync = SyncService(db, MockTransport(chunkDelay: Duration.zero));

    expect(await sync.run(), isTrue);

    final proof = await _getProof(db);
    expect(proof.status, 'sent');
    expect(proof.clientProofUuid, uuid);
    expect(proof.serverProofStatus, isNull);
  });
}

Future<void> _insertProof(AppDatabase db) => db
    .into(db.workProofs)
    .insert(
      WorkProofsCompanion.insert(
        id: 'proof-1',
        title: 'Crossing',
        location: 'RN1 PK 12',
        requiredJson: '["before","after"]',
      ),
    );

Future<WorkProof> _getProof(AppDatabase db) => (db.select(
  db.workProofs,
)..where((row) => row.id.equals('proof-1'))).getSingle();

Future<File> _createPhotoFile(
  Directory directory, [
  String name = 'after.jpg',
]) async {
  final file = File('${directory.path}\\$name');
  await file.writeAsBytes([0xFF, 0xD8, 0xFF]);
  return file;
}

Future<void> _setAfterPhotoPath(AppDatabase db, String path) =>
    (db.update(db.workProofs)..where((row) => row.id.equals('proof-1'))).write(
      WorkProofsCompanion(afterPhotoPath: Value(path)),
    );
