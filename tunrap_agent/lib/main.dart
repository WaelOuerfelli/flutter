import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/db/app_database.dart';
import 'core/db/providers.dart';
import 'core/db/seed.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final db = AppDatabase();
  await seedIfEmpty(db);
  
  runApp(ProviderScope(
    overrides: [databaseProvider.overrideWithValue(db)],
    child: const TunrapApp(),
  ));
}
