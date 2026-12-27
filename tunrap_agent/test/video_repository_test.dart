import 'dart:io';

import 'package:camera/camera.dart' show XFile;
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tunrap_agent/core/db/app_database.dart';
import 'package:tunrap_agent/features/survey/video_repository.dart';
import 'package:tunrap_agent/features/sync/sync_service.dart';
import 'package:tunrap_agent/features/sync/sync_transport.dart';

const _pathProviderChannel = MethodChannel('plugins.flutter.io/path_provider');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory root;
  late Directory documents;
  late AppDatabase db;
  late int surveyId;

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
    surveyId = await db
        .into(db.surveys)
        .insert(
          SurveysCompanion.insert(
            missionId: 'mission-1',
            startedAt: DateTime.utc(2026, 12, 27, 8),
          ),
        );
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_pathProviderChannel, null);
    await db.close();
    if (await root.exists()) await root.delete(recursive: true);
  });

  test(
    'queues a copied recording with mission and Survey local owners',
    () async {
      final source = File(p.join(root.path, 'capture.mp4'));
      await source.writeAsBytes([1, 2, 3, 4]);

      await VideoRepository(db).saveRecording(
        missionId: 'mission-1',
        surveyLocalId: surveyId,
        file: XFile(source.path),
      );

      expect(await source.exists(), isFalse);
      final item = (await db.select(db.syncItems).get()).single;
      expect(item.kind, 'video');
      expect(item.missionId, 'mission-1');
      expect(item.missionLocalId, 'mission-1');
      expect(item.surveyLocalId, surveyId);
      expect(item.workProofLocalId, isNull);
      expect(item.filePath, isNotNull);
      expect(await File(item.filePath!).exists(), isTrue);
      expect(p.extension(item.filePath!), '.mp4');
    },
  );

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
        VideoRepository(db).saveRecording(
          missionId: 'mission-1',
          surveyLocalId: surveyId,
          file: XFile(source.path),
        ),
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

  test(
    'sends the Survey before its video and removes the file after success',
    () async {
      final first = DateTime.utc(2026, 12, 27, 8);
      for (var index = 0; index < 2; index++) {
        await db
            .into(db.gpsPoints)
            .insert(
              GpsPointsCompanion.insert(
                missionId: 'mission-1',
                surveyId: Value(surveyId),
                lat: 33.0 + index / 100,
                lng: 10.0 + index / 100,
                pk: index * 100,
                ts: first.add(Duration(seconds: index)),
              ),
            );
      }
      final source = File(p.join(root.path, 'capture.mp4'));
      await source.writeAsBytes([1, 2, 3, 4]);
      await VideoRepository(db).saveRecording(
        missionId: 'mission-1',
        surveyLocalId: surveyId,
        file: XFile(source.path),
      );
      final video = (await db.select(db.syncItems).getSingle());
      final sentKinds = <String>[];
      final service = SyncService(db, _RecordingTransport(sentKinds));

      expect(await service.run(), isTrue);
      expect(sentKinds, ['track', 'video']);
      expect(
        (await (db.select(
          db.surveys,
        )..where((row) => row.id.equals(surveyId))).getSingle()).syncStatus,
        'sent',
      );
      expect(await File(video.filePath!).exists(), isFalse);
      final dependency = await db.select(db.syncItemDependencies).getSingle();
      expect(dependency.syncItemId, video.id);
    },
  );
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
