import 'dart:io';

import 'package:camera/camera.dart' show XFile;
import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tunrap_agent/core/db/app_database.dart';
import 'package:tunrap_agent/features/survey/video_repository.dart';

const _pathProviderChannel = MethodChannel('plugins.flutter.io/path_provider');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory root;
  late Directory documents;
  late AppDatabase db;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('video-repository-test-');
    documents = Directory(p.join(root.path, 'documents'));
    await documents.create();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_pathProviderChannel, (call) async {
          if (call.method == 'getApplicationDocumentsDirectory') {
            return documents.path;
          }
          return null;
        });
    db = AppDatabase.forTesting(NativeDatabase.memory());
    await db.customSelect('SELECT 1').getSingle();
    await db
        .into(db.missions)
        .insert(
          MissionsCompanion.insert(
            id: 'mission-1',
            route: 'RN1',
            label: 'Test',
            fromPk: 0,
            toPk: 100,
            startLat: 33,
            startLng: 10,
            endLat: 34,
            endLng: 11,
            totalSegments: 1,
            date: '2026-12-27',
          ),
        );
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_pathProviderChannel, null);
    await db.close();
    if (await root.exists()) await root.delete(recursive: true);
  });

  test('queues a copied recording with its local mission owner', () async {
    final source = File(p.join(root.path, 'capture.mp4'));
    await source.writeAsBytes([1, 2, 3, 4]);

    await VideoRepository(db).saveRecording('mission-1', XFile(source.path));

    expect(await source.exists(), isFalse);
    final item = (await db.select(db.syncItems).get()).single;
    expect(item.kind, 'video');
    expect(item.missionId, 'mission-1');
    expect(item.missionLocalId, 'mission-1');
    expect(item.workProofLocalId, isNull);
    expect(item.filePath, isNotNull);
    expect(await File(item.filePath!).exists(), isTrue);
    expect(p.extension(item.filePath!), '.mp4');
  });

  test(
    'preserves the source and removes the new copy when DB insert fails',
    () async {
      final source = File(p.join(root.path, 'capture.mp4'));
      await source.writeAsBytes([1, 2, 3, 4]);
      await db.customStatement('''
      CREATE TRIGGER reject_video_queue_insert
      BEFORE INSERT ON sync_items
      WHEN NEW.kind = 'video'
      BEGIN
        SELECT RAISE(ABORT, 'simulated queue insert failure');
      END
    ''');

      await expectLater(
        VideoRepository(db).saveRecording('mission-1', XFile(source.path)),
        throwsA(anything),
      );

      expect(await source.exists(), isTrue);
      expect(
        await Directory(p.join(documents.path, 'videos')).list().isEmpty,
        isTrue,
      );
      expect(await db.select(db.syncItems).get(), isEmpty);
    },
  );
}
