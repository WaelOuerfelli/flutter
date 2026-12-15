import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:tunrap_agent/app.dart';

void main() {
  testWidgets('TunRAP Lite displays correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: TunrapApp()));

    expect(find.text('Se connecter'), findsOneWidget);
  });
}
