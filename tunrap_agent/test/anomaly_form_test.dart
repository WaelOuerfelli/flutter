import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tunrap_agent/core/db/app_database.dart';
import 'package:tunrap_agent/core/db/providers.dart';
import 'package:tunrap_agent/features/survey/anomaly_draft.dart';
import 'package:tunrap_agent/features/survey/anomaly_form_screen.dart';
import 'package:tunrap_agent/l10n/app_localizations.dart';

void main() {
  testWidgets('shows a save error and re-enables the anomaly form', (
    tester,
  ) async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(db.close);
    await db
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
            date: '2026-12-26',
          ),
        );
    final localizations = await AppLocalizations.delegate.load(
      const Locale('fr'),
    );
    final reportedErrors = <FlutterErrorDetails>[];
    final previousHandler = FlutterError.onError;
    FlutterError.onError = reportedErrors.add;
    addTearDown(() => FlutterError.onError = previousHandler);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          locale: const Locale('fr'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const AnomalyFormScreen(
            draft: AnomalyDraft(
              missionId: 'mission-1',
              surveyId: 999,
              pk: 12,
              segmentIndex: 0,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final saveButton = find.widgetWithText(
      FilledButton,
      localizations.saveAnomaly,
    );

    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    expect(find.text(localizations.saveAnomalyFailed), findsOneWidget);
    expect(tester.widget<FilledButton>(saveButton).onPressed, isNotNull);
    expect(await db.select(db.anomalies).get(), isEmpty);
    expect(reportedErrors, hasLength(1));
  });
}
