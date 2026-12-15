import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';
import 'core/db/app_database.dart';
import 'core/db/providers.dart';
import 'core/db/seed.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final db = AppDatabase();
  await seedIfEmpty(db);
  // TEMPORAIRE (validation étape 2) : à supprimer ensuite.
  debugPrint('Missions en base : ${(await db.select(db.missions).get()).length}');
  runApp(ProviderScope(
    overrides: [databaseProvider.overrideWithValue(db)],
    child: const TunrapApp(),
  ));
}
