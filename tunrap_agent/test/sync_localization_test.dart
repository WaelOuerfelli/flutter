import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tunrap_agent/l10n/app_localizations.dart';

void main() {
  testWidgets('sync failure message is localized in French', (tester) async {
    late String message;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('fr'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) {
            message = AppLocalizations.of(context)!.syncFailed;
            return Text(message);
          },
        ),
      ),
    );

    expect(
      message,
      'La synchronisation locale a échoué. Les éléments non envoyés restent dans la file.',
    );
    expect(find.text(message), findsOneWidget);
  });

  testWidgets('sync failure message uses Arabic RTL localization', (
    tester,
  ) async {
    late String message;
    late TextDirection direction;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ar'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) {
            message = AppLocalizations.of(context)!.syncFailed;
            direction = Directionality.of(context);
            return Text(message);
          },
        ),
      ),
    );

    expect(
      message,
      'تعذرت المزامنة المحلية. تبقى العناصر غير المرسلة في قائمة الانتظار.',
    );
    expect(direction, TextDirection.rtl);
    expect(find.text(message), findsOneWidget);
  });
}
