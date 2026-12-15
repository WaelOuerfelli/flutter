import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app_database.dart';

/// Fourni (override) dans main.dart avec l'instance ouverte.
final databaseProvider = Provider<AppDatabase>(
  (ref) => throw UnimplementedError('databaseProvider doit être overridé dans main.dart'),
);
