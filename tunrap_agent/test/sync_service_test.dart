import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tunrap_agent/core/db/app_database.dart';
import 'package:tunrap_agent/features/sync/mock_transport.dart';
import 'package:tunrap_agent/features/sync/sync_service.dart';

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
}
