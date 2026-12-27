import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tunrap_agent/core/db/app_database.dart';
import 'package:tunrap_agent/features/sync/mock_transport.dart';
import 'package:tunrap_agent/features/sync/sync_service.dart';
import 'package:tunrap_agent/features/sync/sync_transport.dart';

// Nécessite SQLite sur la machine de développement (Linux/macOS : présent).
// Si ce test échoue uniquement à cause de SQLite sous Windows, tu peux l'ignorer.
void main() {
  test('reprise après une coupure à 60 % sans perte (BF08)', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await db
        .into(db.syncItems)
        .insert(
          SyncItemsCompanion.insert(
            missionId: 'm1',
            kind: 'video',
            totalBytes: 1000,
          ),
        );

    final svc = SyncService(db, MockTransport(chunkDelay: Duration.zero));

    MockTransport.dropAt = 0.6;
    expect(await svc.run(), isFalse);
    var item = await db.select(db.syncItems).getSingle();
    expect(item.status, 'failed');
    expect(
      item.sentBytes,
      greaterThanOrEqualTo(600),
    ); // l'avancement est conservé
    expect(item.attemptCount, 1);
    expect(item.lastAttemptAt, isNotNull);
    expect(item.lastError, isNotNull);
    expect(item.nextAttemptAt, isNotNull);

    expect(await svc.run(), isTrue); // reprise
    item = await db.select(db.syncItems).getSingle();
    expect(item.status, 'sent');
    expect(item.sentBytes, 1000);
    expect(item.attemptCount, 2);
    expect(item.lastError, isNull);
    expect(item.nextAttemptAt, isNull);
  });

  test('sends an anomaly after the Survey it references', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await db
        .into(db.missions)
        .insert(
          MissionsCompanion.insert(
            id: 'mission-1',
            route: 'RN1',
            label: 'Sfax',
            fromPk: 0,
            toPk: 100,
            startLat: 33,
            startLng: 10,
            endLat: 34,
            endLng: 11,
            totalSegments: 1,
            date: '2026-03-10',
          ),
        );
    final surveyId = await db
        .into(db.surveys)
        .insert(
          SurveysCompanion.insert(
            missionId: 'mission-1',
            startedAt: DateTime.utc(2026, 3, 10, 8),
          ),
        );
    final anomalyId = await db
        .into(db.anomalies)
        .insert(
          AnomaliesCompanion.insert(
            missionId: 'mission-1',
            surveyId: Value(surveyId),
            segmentIndex: 0,
            pk: 10,
            type: 'fishtail',
            source: 'manual',
            validatedBy: 'AG-1',
            createdAt: DateTime.utc(2026, 3, 10, 8, 1),
          ),
        );
    final sentKinds = <String>[];

    expect(await SyncService(db, _RecordingTransport(sentKinds)).run(), isTrue);

    expect(sentKinds, ['track', 'anomalies']);
    final items = await db.select(db.syncItems).get();
    final trackId = items.singleWhere((item) => item.kind == 'track').id;
    final anomalySyncId = items
        .singleWhere((item) => item.kind == 'anomalies')
        .id;
    final dependency = await db.select(db.syncItemDependencies).getSingle();
    expect(dependency.syncItemId, anomalySyncId);
    expect(dependency.dependsOnSyncItemId, trackId);
    expect(
      (await (db.select(
        db.anomalies,
      )..where((row) => row.id.equals(anomalyId))).getSingle()).synced,
      isTrue,
    );
  });
}

class _RecordingTransport implements SyncTransport {
  _RecordingTransport(this.sentKinds);
  final List<String> sentKinds;

  @override
  Future<void> send(SyncItem item, void Function(int sent) onProgress) async {
    sentKinds.add(item.kind);
    onProgress(item.totalBytes);
  }
}
