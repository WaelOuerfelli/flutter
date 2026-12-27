import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:tunrap_agent/core/db/app_database.dart';
import 'package:tunrap_agent/core/db/providers.dart';
import 'package:tunrap_agent/features/survey/anomaly_draft.dart';
import 'package:tunrap_agent/features/survey/anomaly_form_screen.dart';
import 'package:tunrap_agent/features/works/proof_screen.dart';
import 'package:tunrap_agent/l10n/app_localizations.dart';

const _pathProviderChannel = MethodChannel('plugins.flutter.io/path_provider');
const _imagePickerChannel = MethodChannel('plugins.flutter.io/image_picker');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory root;
  late Directory documents;
  late List<String> pickerResults;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('tunrap-photo-test-');
    documents = Directory(p.join(root.path, 'documents'));
    await documents.create();
    pickerResults = [];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      ..setMockMethodCallHandler(_pathProviderChannel, (call) async {
        if (call.method == 'getApplicationDocumentsDirectory') {
          return documents.path;
        }
        if (call.method == 'getTemporaryDirectory') return root.path;
        return null;
      })
      ..setMockMethodCallHandler(_imagePickerChannel, (call) async {
        if (call.method == 'pickImage' && pickerResults.isNotEmpty) {
          return pickerResults.removeAt(0);
        }
        return null;
      });
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      ..setMockMethodCallHandler(_pathProviderChannel, null)
      ..setMockMethodCallHandler(_imagePickerChannel, null);
    await root.delete(recursive: true);
  });

  testWidgets('stores all anomaly photos relationally and keeps photosJson', (
    tester,
  ) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final surveyId = await _insertMission(db);
    final sourcePath = _fixtureImage().path;
    pickerResults.addAll([sourcePath, sourcePath]);
    final t = await AppLocalizations.delegate.load(const Locale('fr'));
    final errors = <FlutterErrorDetails>[];
    final previousHandler = FlutterError.onError;
    FlutterError.onError = errors.add;
    addTearDown(() => FlutterError.onError = previousHandler);
    final router = _anomalyRouter(surveyId);
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp.router(
          routerConfig: router,
          locale: const Locale('fr'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(AnomalyFormScreen), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -600));
    await tester.pumpAndSettle();

    final addPhoto = find.byKey(const ValueKey('anomaly_add_photo'));
    await tester.tap(addPhoto);
    await tester.pumpAndSettle();
    await tester.tap(addPhoto);
    await tester.pumpAndSettle();
    expect(find.text('${t.photosWord} (2)'), findsOneWidget);
    final saveButton = find.widgetWithText(FilledButton, t.saveAnomaly);
    await tester.ensureVisible(saveButton);
    await tester.pumpAndSettle();
    expect(tester.widget<FilledButton>(saveButton).onPressed, isNotNull);
    await _invokeFileCallback(
      tester,
      tester.widget<FilledButton>(saveButton).onPressed!,
    );
    FlutterError.onError = previousHandler;
    expect(
      errors,
      isEmpty,
      reason: errors.map((error) => error.exception.toString()).join('\n'),
    );
    final anomalies = await db.select(db.anomalies).get();
    final photos = await db.select(db.photos).get();
    final relations = await db.select(db.anomalyPhotos).get();
    expect(anomalies, hasLength(1));
    expect(photos, hasLength(2));
    expect(relations, hasLength(2));
    expect(photos.map((photo) => p.extension(photo.localPath)).toSet(), {
      '.png',
    });
    expect(photos.map((photo) => photo.localPath).toSet(), hasLength(2));
    expect(
      photos
          .map((photo) => p.basenameWithoutExtension(photo.localPath))
          .every(
            (name) => RegExp(
              r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
            ).hasMatch(name),
          ),
      isTrue,
    );
    expect(photos.map((photo) => photo.clientUuid).toSet(), hasLength(2));
    expect(photos.every((photo) => File(photo.localPath).existsSync()), isTrue);
    expect(photos.every((photo) => photo.takenAt != null), isTrue);
    expect(photos.every((photo) => photo.latitude == null), isTrue);
    expect(photos.every((photo) => photo.longitude == null), isTrue);
    expect(photos.every((photo) => photo.stage == null), isTrue);
    expect(photos.every((photo) => photo.contentType == null), isTrue);
    expect(
      (jsonDecode(anomalies.single.photosJson) as List).toSet(),
      photos.map((photo) => photo.localPath).toSet(),
    );
    expect(relations.map((relation) => relation.anomalyId).toSet(), {
      anomalies.single.id,
    });
    expect(
      relations.map((relation) => relation.photoId).toSet(),
      photos.map((photo) => photo.id).toSet(),
    );
    await _unmountAndReleaseFiles(tester);
  });

  testWidgets(
    'cleans up anomaly photo copies when the relation transaction fails',
    (tester) async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final surveyId = await _insertMission(db);
      pickerResults.add(_fixtureImage().path);
      await db.customStatement('''
      CREATE TRIGGER fail_anomaly_photo_link
      BEFORE INSERT ON anomaly_photos
      BEGIN
        SELECT RAISE(ABORT, 'forced relation failure');
      END
    ''');
      final t = await AppLocalizations.delegate.load(const Locale('fr'));
      final errors = _captureFlutterErrors();
      final router = _anomalyRouter(surveyId);
      addTearDown(router.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [databaseProvider.overrideWithValue(db)],
          child: MaterialApp.router(
            routerConfig: router,
            locale: const Locale('fr'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.drag(find.byType(ListView), const Offset(0, -600));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('anomaly_add_photo')));
      await tester.pumpAndSettle();
      final saveButton = find.widgetWithText(FilledButton, t.saveAnomaly);
      await _invokeFileCallback(
        tester,
        tester.widget<FilledButton>(saveButton).onPressed!,
      );
      errors.restore();

      expect(await db.select(db.anomalies).get(), isEmpty);
      expect(await db.select(db.photos).get(), isEmpty);
      expect(await db.select(db.anomalyPhotos).get(), isEmpty);
      expect(Directory(p.join(documents.path, 'photos')).listSync(), isEmpty);
      expect(find.text(t.saveAnomalyFailed), findsOneWidget);
      expect(errors.errors, hasLength(1));
      await _unmountAndReleaseFiles(tester);
    },
  );

  testWidgets(
    'reports a failed anomaly photo copy without saving partial data',
    (tester) async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final surveyId = await _insertMission(db);
      final documentsBlocker = File(p.join(root.path, 'documents-file'));
      await tester.runAsync(
        () => documentsBlocker.writeAsString('not a directory'),
      );
      documents = Directory(documentsBlocker.path);
      pickerResults.add(_fixtureImage().path);
      final t = await AppLocalizations.delegate.load(const Locale('fr'));
      final errors = _captureFlutterErrors();
      final router = _anomalyRouter(surveyId);
      addTearDown(router.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [databaseProvider.overrideWithValue(db)],
          child: MaterialApp.router(
            routerConfig: router,
            locale: const Locale('fr'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.drag(find.byType(ListView), const Offset(0, -600));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('anomaly_add_photo')));
      await tester.pumpAndSettle();
      final saveButton = find.widgetWithText(FilledButton, t.saveAnomaly);
      await _invokeFileCallback(
        tester,
        tester.widget<FilledButton>(saveButton).onPressed!,
      );
      errors.restore();

      expect(await db.select(db.anomalies).get(), isEmpty);
      expect(await db.select(db.photos).get(), isEmpty);
      expect(find.text(t.saveAnomalyFailed), findsOneWidget);
      expect(errors.errors, hasLength(1));
      await _unmountAndReleaseFiles(tester);
    },
  );

  testWidgets('associates proof after photo and preserves afterPhotoPath', (
    tester,
  ) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await _insertProof(db);
    pickerResults.add(_fixtureImage().path);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          locale: const Locale('fr'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ProofScreen(proofId: 'proof-1'),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final photoButton = find.byType(IconButton);
    await _invokeFileCallback(
      tester,
      tester.widget<IconButton>(photoButton).onPressed!,
      pump: false,
    );

    final proof = await (db.select(
      db.workProofs,
    )..where((row) => row.id.equals('proof-1'))).getSingle();
    final photos = await db.select(db.photos).get();
    final proofPhotos = await db.select(db.proofPhotos).get();
    expect(proof.afterPhotoPath, isNotNull);
    expect(File(proof.afterPhotoPath!).existsSync(), isTrue);
    expect(photos, hasLength(1));
    expect(proofPhotos, hasLength(1));
    expect(proofPhotos.single.workProofId, 'proof-1');
    expect(proofPhotos.single.photoId, photos.single.id);
    expect(photos.single.localPath, proof.afterPhotoPath);
    expect(photos.single.takenAt, isNotNull);
    expect(photos.single.stage, 'after');
    expect(photos.single.latitude, isNull);
    expect(photos.single.longitude, isNull);
    expect(await db.select(db.anomalyPhotos).get(), isEmpty);
    await _unmountAndReleaseFiles(tester);
  });

  testWidgets(
    'rolls back proof photo records and deletes the copied file on failure',
    (tester) async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      await _insertProof(db);
      pickerResults.add(_fixtureImage().path);
      await db.customStatement('''
      CREATE TRIGGER fail_proof_photo_link
      BEFORE INSERT ON proof_photos
      BEGIN
        SELECT RAISE(ABORT, 'forced relation failure');
      END
    ''');
      final t = await AppLocalizations.delegate.load(const Locale('fr'));
      final errors = _captureFlutterErrors();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [databaseProvider.overrideWithValue(db)],
          child: MaterialApp(
            locale: const Locale('fr'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const ProofScreen(proofId: 'proof-1'),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final photoButton = find.byType(IconButton);
      await _invokeFileCallback(
        tester,
        tester.widget<IconButton>(photoButton).onPressed!,
      );
      errors.restore();

      final proof = await (db.select(
        db.workProofs,
      )..where((row) => row.id.equals('proof-1'))).getSingle();
      expect(proof.afterPhotoPath, isNull);
      expect(await db.select(db.photos).get(), isEmpty);
      expect(await db.select(db.proofPhotos).get(), isEmpty);
      expect(Directory(p.join(documents.path, 'proofs')).listSync(), isEmpty);
      expect(find.text(t.photoSaveFailed), findsOneWidget);
      expect(errors.errors, hasLength(1));
      await _unmountAndReleaseFiles(tester);
    },
  );

  testWidgets('shows a placeholder when an existing after photo is missing', (
    tester,
  ) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    final missingPath = p.join(root.path, 'missing.png');
    await _insertProof(db, afterPhotoPath: missingPath);
    final t = await AppLocalizations.delegate.load(const Locale('fr'));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: const MaterialApp(
          locale: Locale('fr'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ProofScreen(proofId: 'proof-1'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Crossing'), findsOneWidget);
    expect(find.byTooltip('Prendre la photo'), findsNothing);
    expect(find.byIcon(Icons.broken_image_outlined), findsOneWidget);
    expect(find.text(t.proofPhotoMissing), findsOneWidget);
    final sendButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, t.sendProof),
    );
    expect(sendButton.onPressed, isNull);
    await _unmountAndReleaseFiles(tester);
  });
}

GoRouter _anomalyRouter(int surveyId) => GoRouter(
  initialLocation: '/anomaly',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SizedBox(),
      routes: [
        GoRoute(
          path: 'anomaly',
          builder: (context, state) => AnomalyFormScreen(
            draft: AnomalyDraft(
              missionId: 'mission-1',
              surveyId: surveyId,
              pk: 12,
              segmentIndex: 0,
            ),
          ),
        ),
      ],
    ),
  ],
);

Future<int> _insertMission(AppDatabase db) async {
  await db
      .into(db.missions)
      .insert(
        MissionsCompanion.insert(
          id: 'mission-1',
          route: 'RN1',
          label: 'Test mission',
          fromPk: 0,
          toPk: 1000,
          startLat: 33,
          startLng: 10,
          endLat: 34,
          endLng: 11,
          totalSegments: 10,
          date: '2026-12-26',
        ),
      );
  return db
      .into(db.surveys)
      .insert(
        SurveysCompanion.insert(
          missionId: 'mission-1',
          startedAt: DateTime.now(),
        ),
      );
}

Future<void> _insertProof(AppDatabase db, {String? afterPhotoPath}) async {
  await db
      .into(db.workProofs)
      .insert(
        WorkProofsCompanion.insert(
          id: 'proof-1',
          title: 'Crossing',
          location: 'RN1 PK 12',
          requiredJson: '[]',
          afterPhotoPath: Value(afterPhotoPath),
        ),
      );
}

File _fixtureImage() =>
    File(p.join(Directory.current.path, 'web', 'favicon.png'));

Future<void> _invokeFileCallback(
  WidgetTester tester,
  VoidCallback callback, {
  bool pump = true,
}) async {
  await tester.runAsync(() async {
    callback();
    await Future<void>.delayed(const Duration(seconds: 1));
  });
  if (pump) await tester.pumpAndSettle();
}

Future<void> _unmountAndReleaseFiles(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pumpAndSettle();
  PaintingBinding.instance.imageCache
    ..clear()
    ..clearLiveImages();
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 200)),
  );
}

class _CapturedFlutterErrors {
  _CapturedFlutterErrors() : previousHandler = FlutterError.onError {
    FlutterError.onError = errors.add;
    addTearDown(restore);
  }

  final List<FlutterErrorDetails> errors = [];
  final void Function(FlutterErrorDetails)? previousHandler;

  void restore() => FlutterError.onError = previousHandler;
}

_CapturedFlutterErrors _captureFlutterErrors() => _CapturedFlutterErrors();
