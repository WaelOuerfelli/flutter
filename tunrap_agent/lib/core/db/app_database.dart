import 'dart:io';
import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Agents,
    Missions,
    Surveys,
    Photos,
    Anomalies,
    Detections,
    SpeedPoints,
    SpeedMeasures,
    GpsPoints,
    WorkProofs,
    SyncItems,
    AnomalyPhotos,
    ProofPhotos,
    SyncItemDependencies,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_open());

  /// Pour les tests (base en mémoire).
  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from == 1 && (to == 2 || to == 3)) {
        await _enableForeignKeys(m.database);
        await m.database.transaction(() async {
          await m.createTable(surveys);
          await m.createTable(photos);
          await m.createTable(speedPoints);
          await m.createTable(anomalyPhotos);
          await m.createTable(proofPhotos);
          await m.createTable(syncItemDependencies);

          await m.addColumn(missions, missions.serverId);
          await m.addColumn(anomalies, anomalies.clientUuid);
          await m.addColumn(anomalies, anomalies.surveyId);
          await m.addColumn(detections, detections.clientUuid);
          await m.addColumn(detections, detections.surveyId);
          await m.addColumn(detections, detections.bboxJson);
          await m.addColumn(detections, detections.modelVersion);
          await m.addColumn(detections, detections.reviewedAt);
          await m.addColumn(gpsPoints, gpsPoints.surveyId);
          await m.addColumn(speedMeasures, speedMeasures.speedPointId);
          await m.addColumn(speedMeasures, speedMeasures.measuredAt);
          await m.addColumn(workProofs, workProofs.proofRequestServerId);
          await m.addColumn(workProofs, workProofs.clientProofUuid);
          await m.addColumn(workProofs, workProofs.submittedAt);
          await m.addColumn(workProofs, workProofs.latitude);
          await m.addColumn(workProofs, workProofs.longitude);
          await m.addColumn(workProofs, workProofs.comment);
          await m.addColumn(workProofs, workProofs.checklistAnswersJson);
          await m.addColumn(workProofs, workProofs.serverProofStatus);
          await m.addColumn(syncItems, syncItems.missionLocalId);
          await m.addColumn(syncItems, syncItems.surveyLocalId);
          await m.addColumn(syncItems, syncItems.workProofLocalId);
          await m.addColumn(syncItems, syncItems.attemptCount);
          await m.addColumn(syncItems, syncItems.lastError);
          await m.addColumn(syncItems, syncItems.lastAttemptAt);
          await m.addColumn(syncItems, syncItems.nextAttemptAt);
          if (to == 3) {
            await m.addColumn(syncItems, syncItems.sourceSnapshotJson);
          }

          await m.createAll();
          await _backfillClientIds();
          await _backfillSyncItemOwners();
          await _backfillLegacyPhotos();
          await _verifyForeignKeys(m.database);
        });
      } else if (from == 2 && to == 3) {
        await m.database.transaction(() async {
          await m.addColumn(syncItems, syncItems.sourceSnapshotJson);
        });
      } else {
        throw StateError('Unsupported database migration: $from -> $to');
      }
    },
    beforeOpen: (_) => _enableForeignKeys(this),
  );

  Future<void> _backfillClientIds() async {
    const uuid = Uuid();
    final oldAnomalies = await select(anomalies).get();
    for (final row in oldAnomalies) {
      if (row.clientUuid == null) {
        await (update(anomalies)..where((a) => a.id.equals(row.id))).write(
          AnomaliesCompanion(clientUuid: Value(uuid.v4())),
        );
      }
    }

    final oldDetections = await select(detections).get();
    for (final row in oldDetections) {
      if (row.clientUuid == null) {
        await (update(detections)..where((d) => d.id.equals(row.id))).write(
          DetectionsCompanion(clientUuid: Value(uuid.v4())),
        );
      }
    }

    final oldProofs = await select(workProofs).get();
    for (final row in oldProofs) {
      if (row.clientProofUuid == null &&
          (row.status == 'ready' || row.status == 'sent')) {
        await (update(workProofs)..where((proof) => proof.id.equals(row.id)))
            .write(WorkProofsCompanion(clientProofUuid: Value(uuid.v4())));
      }
    }
  }

  Future<void> _backfillSyncItemOwners() async {
    final missionIds = (await select(
      missions,
    ).get()).map((row) => row.id).toSet();
    final proofIds = (await select(
      workProofs,
    ).get()).map((row) => row.id).toSet();
    final oldItems = await customSelect(
      'SELECT id, mission_id, mission_local_id, work_proof_local_id, kind '
      'FROM sync_items',
    ).get();

    for (final row in oldItems) {
      final missionLocalId = row.read<String?>('mission_local_id');
      final workProofLocalId = row.read<String?>('work_proof_local_id');
      if (missionLocalId != null || workProofLocalId != null) continue;
      final id = row.read<int>('id');
      final missionId = row.read<String>('mission_id');
      final kind = row.read<String>('kind');

      if (const {'anomalies', 'radar', 'track', 'video'}.contains(kind) &&
          missionIds.contains(missionId)) {
        await (update(syncItems)..where((item) => item.id.equals(id))).write(
          SyncItemsCompanion(missionLocalId: Value(missionId)),
        );
      } else if (kind == 'proof' && proofIds.contains(missionId)) {
        await (update(syncItems)..where((item) => item.id.equals(id))).write(
          SyncItemsCompanion(workProofLocalId: Value(missionId)),
        );
      }
    }
  }

  Future<void> _backfillLegacyPhotos() async {
    const uuid = Uuid();
    final idsByPath = <String, int>{};

    Future<int> photoIdFor(String storedPath) async {
      final normalizedPath = p.normalize(storedPath);
      final knownId = idsByPath[normalizedPath];
      if (knownId != null) return knownId;

      final id = await into(photos).insert(
        PhotosCompanion.insert(
          clientUuid: Value(uuid.v4()),
          localPath: normalizedPath,
          uploadStatus: const Value('legacyIncomplete'),
        ),
      );
      idsByPath[normalizedPath] = id;
      return id;
    }

    final oldAnomalies = await select(anomalies).get();
    for (final anomaly in oldAnomalies) {
      final paths = (jsonDecode(anomaly.photosJson) as List<dynamic>).map(
        (path) => path as String,
      );
      for (final storedPath in paths) {
        final photoId = await photoIdFor(storedPath);
        await into(anomalyPhotos).insert(
          AnomalyPhotosCompanion.insert(
            anomalyId: anomaly.id,
            photoId: photoId,
          ),
          mode: InsertMode.insertOrIgnore,
        );
      }
    }

    final oldProofs = await select(workProofs).get();
    for (final proof in oldProofs) {
      final storedPath = proof.afterPhotoPath;
      if (storedPath == null) continue;
      final photoId = await photoIdFor(storedPath);
      await into(proofPhotos).insert(
        ProofPhotosCompanion.insert(workProofId: proof.id, photoId: photoId),
        mode: InsertMode.insertOrIgnore,
      );
    }
  }

  Future<void> _enableForeignKeys(GeneratedDatabase database) async {
    await database.customStatement('PRAGMA foreign_keys = ON');
    final result = await database
        .customSelect('PRAGMA foreign_keys')
        .getSingle();
    if (result.read<int>('foreign_keys') != 1) {
      throw StateError('SQLite foreign-key enforcement is not enabled');
    }
  }

  Future<void> _verifyForeignKeys(GeneratedDatabase database) async {
    final violations = await database
        .customSelect('PRAGMA foreign_key_check')
        .get();
    if (violations.isNotEmpty) {
      throw StateError(
        'Foreign-key violations found during database migration: '
        '${violations.length}',
      );
    }
  }
}

LazyDatabase _open() => LazyDatabase(() async {
  final dir = await getApplicationDocumentsDirectory();
  final file = File(p.join(dir.path, 'tunrap.sqlite'));
  return NativeDatabase.createInBackground(
    file,
    setup: (database) => database.execute('PRAGMA foreign_keys = ON'),
  );
});
