import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tunrap_agent/core/db/app_database.dart';
import 'package:tunrap_agent/features/sync/sync_queue_repository.dart';
import 'package:tunrap_agent/features/sync/sync_service.dart';
import 'package:tunrap_agent/features/sync/sync_transport.dart';

void main() {
  late AppDatabase db;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await db.customSelect('SELECT 1').getSingle();
  });

  tearDown(() => db.close());

  test(
    'aggregate upsert is repeatable and resets only a changed batch',
    () async {
      await _insertMission(db);
      final queue = SyncQueueRepository(db);
      final firstSnapshot = SyncSourceSnapshot(
        sources: const {
          'anomalies': [2, 1, 2],
        },
      ).encode();
      final first = await queue.upsertAggregate(
        missionId: 'mission-1',
        missionLocalId: 'mission-1',
        kind: 'anomalies',
        totalBytes: 800,
        detail: '2 anomalies',
        sourceSnapshotJson: firstSnapshot,
      );
      await (db.update(
        db.syncItems,
      )..where((item) => item.id.equals(first.id))).write(
        const SyncItemsCompanion(
          sentBytes: Value(400),
          status: Value('failed'),
          lastError: Value('old error'),
        ),
      );

      final repeated = await SyncQueueRepository(db).upsertAggregate(
        missionId: 'mission-1',
        missionLocalId: 'mission-1',
        kind: 'anomalies',
        totalBytes: 800,
        detail: '2 anomalies',
        sourceSnapshotJson: firstSnapshot,
      );
      expect(repeated.id, first.id);
      expect(repeated.missionId, 'mission-1');
      expect(repeated.missionLocalId, 'mission-1');
      expect(repeated.surveyLocalId, isNull);
      expect(repeated.sentBytes, 400);
      expect(repeated.lastError, 'old error');

      final changed = await queue.upsertAggregate(
        missionId: 'mission-1',
        missionLocalId: 'mission-1',
        kind: 'anomalies',
        totalBytes: 1200,
        detail: '3 anomalies',
        sourceSnapshotJson: SyncSourceSnapshot(
          sources: const {
            'anomalies': [1, 2, 3],
          },
        ).encode(),
      );
      expect(changed.id, first.id);
      expect(changed.missionId, 'mission-1');
      expect(changed.sentBytes, 0);
      expect(changed.lastError, isNull);
      expect(await db.select(db.syncItems).get(), hasLength(1));
    },
  );

  test('concurrent aggregate upserts share a stable queue item', () async {
    await _insertMission(db);
    final snapshot = SyncSourceSnapshot(
      sources: const {
        'gpsPoints': [1],
      },
    ).encode();
    final results = await Future.wait([
      SyncQueueRepository(db).upsertAggregate(
        missionId: 'mission-1',
        missionLocalId: 'mission-1',
        kind: 'track',
        totalBytes: 40,
        detail: '1 point',
        sourceSnapshotJson: snapshot,
      ),
      SyncQueueRepository(db).upsertAggregate(
        missionId: 'mission-1',
        missionLocalId: 'mission-1',
        kind: 'track',
        totalBytes: 40,
        detail: '1 point',
        sourceSnapshotJson: snapshot,
      ),
    ]);

    expect(results.map((item) => item.id).toSet(), hasLength(1));
    expect(await db.select(db.syncItems).get(), hasLength(1));
  });

  test(
    'collect attaches mission and proof owners without changing reference IDs',
    () async {
      await _insertMission(db);
      await _insertAnomaly(db, missionId: 'mission-1');
      final speedPointId = await db
          .into(db.speedPoints)
          .insert(SpeedPointsCompanion.insert(missionId: 'mission-1'));
      await db
          .into(db.speedMeasures)
          .insert(
            SpeedMeasuresCompanion.insert(
              missionId: 'mission-1',
              speedPointId: Value(speedPointId),
              segmentIndex: 1,
              speedKmh: 70,
              attached: const Value(true),
              createdAt: DateTime.now(),
            ),
          );
      await db
          .into(db.gpsPoints)
          .insert(
            GpsPointsCompanion.insert(
              missionId: 'mission-1',
              lat: 33,
              lng: 10,
              pk: 12,
              ts: DateTime.now(),
            ),
          );
      await db
          .into(db.detections)
          .insert(
            DetectionsCompanion.insert(
              missionId: 'mission-1',
              pk: 12,
              type: 'pothole',
              confidence: 0.9,
              frameMs: 120,
              createdAt: DateTime.now(),
            ),
          );
      await _insertProof(db, status: 'ready');

      await SyncService(db, _RecordingTransport()).collect();

      final items = await db.select(db.syncItems).get();
      final byKind = {for (final item in items) item.kind: item};
      expect(byKind.keys, {'anomalies', 'radar', 'track', 'proof'});
      for (final kind in ['anomalies', 'radar', 'track']) {
        expect(byKind[kind]!.missionId, 'mission-1');
        expect(byKind[kind]!.missionLocalId, 'mission-1');
        expect(byKind[kind]!.workProofLocalId, isNull);
        expect(byKind[kind]!.surveyLocalId, isNull);
      }
      expect(byKind['proof']!.missionId, 'proof-1');
      expect(byKind['proof']!.workProofLocalId, 'proof-1');
      expect(byKind['proof']!.missionLocalId, isNull);
    },
  );

  test('marks only source rows captured before sending', () async {
    await _insertMission(db);
    final firstAnomalyId = await _insertAnomaly(db, missionId: 'mission-1');
    final transport = _RecordingTransport(
      duringSend: (_) async {
        await _insertAnomaly(db, missionId: 'mission-1');
      },
    );
    final service = SyncService(db, transport);

    expect(await service.run(), isTrue);
    final anomalies = await db.select(db.anomalies).get();
    expect(
      anomalies.singleWhere((row) => row.id == firstAnomalyId).synced,
      isTrue,
    );
    expect(
      anomalies.singleWhere((row) => row.id != firstAnomalyId).synced,
      isFalse,
    );

    final sentItem = (await db.select(db.syncItems).get()).single;
    expect(sentItem.status, 'sent');
    expect(
      SyncSourceSnapshot.decode(sentItem.sourceSnapshotJson!)
          .sources['anomalies'],
      [firstAnomalyId],
    );
  });

  test(
    'successful queue processing preserves the existing proof transition',
    () async {
      await _insertMission(db);
      await _insertProof(db, status: 'ready');

      expect(await SyncService(db, _RecordingTransport()).run(), isTrue);

      final proof = await db.select(db.workProofs).getSingle();
      expect(proof.status, 'sent');
      expect((await db.select(db.syncItems).getSingle()).status, 'sent');
    },
  );

  test('continues independent work after a prerequisite send fails', () async {
    final prerequisiteId = await _insertQueueItem(db, 'prerequisite');
    final dependentId = await _insertQueueItem(db, 'dependent');
    final independentId = await _insertQueueItem(db, 'independent');
    await db
        .into(db.syncItemDependencies)
        .insert(
          SyncItemDependenciesCompanion.insert(
            syncItemId: dependentId,
            dependsOnSyncItemId: prerequisiteId,
          ),
        );
    final transport = _RecordingTransport(failIds: {prerequisiteId});

    expect(await SyncService(db, transport).run(), isFalse);

    final items = {
      for (final item in await db.select(db.syncItems).get()) item.id: item,
    };
    expect(transport.sentIds, [prerequisiteId, independentId]);
    expect(items[prerequisiteId]!.status, 'failed');
    expect(items[dependentId]!.status, 'failed');
    expect(items[dependentId]!.lastError, contains('$prerequisiteId'));
    expect(items[independentId]!.status, 'sent');
  });

  test(
    'orders prerequisites before dependents and detects cycles only locally',
    () async {
      final dependentId = await _insertQueueItem(db, 'dependent');
      final prerequisiteId = await _insertQueueItem(db, 'prerequisite');
      final cycleA = await _insertQueueItem(db, 'cycle-a');
      final cycleB = await _insertQueueItem(db, 'cycle-b');
      final independentId = await _insertQueueItem(db, 'independent');
      await db
          .into(db.syncItemDependencies)
          .insert(
            SyncItemDependenciesCompanion.insert(
              syncItemId: dependentId,
              dependsOnSyncItemId: prerequisiteId,
            ),
          );
      await db.batch((batch) {
        batch.insert(
          db.syncItemDependencies,
          SyncItemDependenciesCompanion.insert(
            syncItemId: cycleA,
            dependsOnSyncItemId: cycleB,
          ),
        );
        batch.insert(
          db.syncItemDependencies,
          SyncItemDependenciesCompanion.insert(
            syncItemId: cycleB,
            dependsOnSyncItemId: cycleA,
          ),
        );
      });
      final transport = _RecordingTransport();

      expect(await SyncService(db, transport).run(), isFalse);

      expect(transport.sentIds, [prerequisiteId, dependentId, independentId]);
      final items = {
        for (final item in await db.select(db.syncItems).get()) item.id: item,
      };
      expect(items[cycleA]!.status, 'failed');
      expect(items[cycleA]!.lastError, contains('cycle'));
      expect(items[cycleB]!.status, 'failed');
    },
  );

  test('records attempts and resumes failed and sending items', () async {
    final failedId = await _insertQueueItem(db, 'failed');
    final sendingId = await _insertQueueItem(db, 'sending');
    await (db.update(
      db.syncItems,
    )..where((item) => item.id.equals(failedId))).write(
      const SyncItemsCompanion(status: Value('failed'), sentBytes: Value(25)),
    );
    await (db.update(
      db.syncItems,
    )..where((item) => item.id.equals(sendingId))).write(
      const SyncItemsCompanion(status: Value('sending'), sentBytes: Value(15)),
    );
    final transport = _RecordingTransport(failIds: {failedId});

    expect(await SyncService(db, transport).run(), isFalse);

    final items = {
      for (final item in await db.select(db.syncItems).get()) item.id: item,
    };
    expect(items[failedId]!.status, 'failed');
    expect(items[failedId]!.attemptCount, 1);
    expect(items[failedId]!.sentBytes, 25);
    expect(items[failedId]!.lastAttemptAt, isNotNull);
    expect(items[failedId]!.lastError, contains('TransportException'));
    expect(items[failedId]!.nextAttemptAt, isNotNull);
    expect(items[sendingId]!.status, 'sent');
    expect(items[sendingId]!.attemptCount, 1);
    expect(items[sendingId]!.lastError, isNull);
    expect(items[sendingId]!.nextAttemptAt, isNull);
  });

  test('persists non-network exceptions and continues the queue', () async {
    final failingId = await _insertQueueItem(db, 'non-network');
    final independentId = await _insertQueueItem(db, 'independent');
    final previousErrorHandler = FlutterError.onError;
    FlutterError.onError = (_) {};
    addTearDown(() => FlutterError.onError = previousErrorHandler);
    final transport = _RecordingTransport(unexpectedErrorIds: {failingId});

    expect(await SyncService(db, transport).run(), isFalse);

    final items = {
      for (final item in await db.select(db.syncItems).get()) item.id: item,
    };
    expect(items[failingId]!.status, 'failed');
    expect(
      items[failingId]!.lastError,
      contains('unexpected transport failure'),
    );
    expect(items[failingId]!.attemptCount, 1);
    expect(items[independentId]!.status, 'sent');
  });

  test('rejects duplicate dependency edges and flags missing prerequisites', () async {
    final dependentId = await _insertQueueItem(db, 'dependent');
    final prerequisiteId = await _insertQueueItem(db, 'prerequisite');
    final edge = SyncItemDependenciesCompanion.insert(
      syncItemId: dependentId,
      dependsOnSyncItemId: prerequisiteId,
    );
    await db.into(db.syncItemDependencies).insert(edge);
    await expectLater(
      db.into(db.syncItemDependencies).insert(edge),
      throwsA(anything),
    );

    await db.customStatement('PRAGMA foreign_keys = OFF');
    await db.customStatement(
      'INSERT INTO sync_item_dependencies (sync_item_id, depends_on_sync_item_id) VALUES ($dependentId, 987654)',
    );
    await db.customStatement('PRAGMA foreign_keys = ON');
    final transport = _RecordingTransport();

    expect(await SyncService(db, transport).run(), isFalse);
    expect(transport.sentIds, [prerequisiteId]);
    final dependent = (await (db.select(
      db.syncItems,
    )..where((item) => item.id.equals(dependentId))).getSingle());
    expect(dependent.status, 'failed');
    expect(dependent.lastError, contains('missing'));
    expect(
      (await (db.select(
        db.syncItems,
      )..where((item) => item.id.equals(prerequisiteId))).getSingle()).status,
      'sent',
    );
  });
}

Future<void> _insertMission(AppDatabase db) => db
    .into(db.missions)
    .insert(
      MissionsCompanion.insert(
        id: 'mission-1',
        route: 'RN1',
        label: 'Test',
        fromPk: 0,
        toPk: 1000,
        startLat: 33,
        startLng: 10,
        endLat: 34,
        endLng: 11,
        totalSegments: 10,
        date: '2026-12-27',
      ),
    );

Future<int> _insertAnomaly(AppDatabase db, {required String missionId}) => db
    .into(db.anomalies)
    .insert(
      AnomaliesCompanion.insert(
        missionId: missionId,
        segmentIndex: 1,
        pk: 100,
        type: 'nids',
        source: 'manual',
        validatedBy: 'agent',
        createdAt: DateTime.now(),
      ),
    );

Future<void> _insertProof(AppDatabase db, {required String status}) => db
    .into(db.workProofs)
    .insert(
      WorkProofsCompanion.insert(
        id: 'proof-1',
        title: 'Bridge',
        location: 'RN1',
        requiredJson: '[]',
        status: Value(status),
      ),
    );

Future<int> _insertQueueItem(AppDatabase db, String detail) => db
    .into(db.syncItems)
    .insert(
      SyncItemsCompanion.insert(
        missionId: 'legacy-polymorphic-owner',
        kind: 'video',
        totalBytes: 100,
        detail: Value(detail),
      ),
    );

class _RecordingTransport implements SyncTransport {
  _RecordingTransport({
    this.failIds = const {},
    this.unexpectedErrorIds = const {},
    this.duringSend,
  });

  final Set<int> failIds;
  final Set<int> unexpectedErrorIds;
  final Future<void> Function(SyncItem item)? duringSend;
  final sentIds = <int>[];

  @override
  Future<void> send(SyncItem item, void Function(int sent) onProgress) async {
    sentIds.add(item.id);
    await duringSend?.call(item);
    onProgress(failIds.contains(item.id) ? item.sentBytes : item.totalBytes);
    if (failIds.contains(item.id)) {
      throw const TransportException('network unavailable');
    }
    if (unexpectedErrorIds.contains(item.id)) {
      throw StateError('unexpected transport failure');
    }
  }
}
