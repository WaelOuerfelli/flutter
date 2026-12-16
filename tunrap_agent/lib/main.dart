
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'app.dart';
import 'core/db/app_database.dart';
import 'core/db/providers.dart';
import 'core/db/seed.dart';
import 'features/auth/session.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  final db = AppDatabase();
  await seedIfEmpty(db);
  final savedBadge = await const FlutterSecureStorage().read(key: kSessionKey);
  runApp(ProviderScope(
    overrides: [
      databaseProvider.overrideWithValue(db),
      initialBadgeProvider.overrideWithValue(savedBadge),
    ],
    child: const TunrapApp(),
  ));
}
