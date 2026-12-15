import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  Agents,
  Missions,
  Anomalies,
  Detections,
  SpeedMeasures,
  GpsPoints,
  SyncItems,
  WorkProofs,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_open());

  /// Pour les tests (base en mémoire).
  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;
}

LazyDatabase _open() => LazyDatabase(() async {
      final dir = await getApplicationDocumentsDirectory();
      final file = File(p.join(dir.path, 'tunrap.sqlite'));
      return NativeDatabase.createInBackground(file);
    });
