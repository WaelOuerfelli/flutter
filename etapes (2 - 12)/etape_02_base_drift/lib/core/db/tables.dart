import 'package:drift/drift.dart';

@DataClassName('Agent')
class Agents extends Table {
  TextColumn get badge => text()(); // matricule, ex. ONSR-MED-0142
  TextColumn get fullName => text()();
  TextColumn get pinHash => text()(); // sha256(sel:pin)
  TextColumn get salt => text()();
  @override
  Set<Column> get primaryKey => {badge};
}

@DataClassName('Mission')
class Missions extends Table {
  TextColumn get id => text()();
  TextColumn get route => text()(); // RN1, RN19, RL941
  TextColumn get label => text()(); // Gabès – Médenine
  IntColumn get fromPk => integer()(); // mètres
  IntColumn get toPk => integer()(); // mètres
  RealColumn get startLat => real()();
  RealColumn get startLng => real()();
  RealColumn get endLat => real()();
  RealColumn get endLng => real()();
  IntColumn get totalSegments => integer()(); // segments de 100 m
  IntColumn get doneSegments => integer().withDefault(const Constant(0))();
  IntColumn get speedLimit => integer().withDefault(const Constant(90))();
  TextColumn get status =>
      text().withDefault(const Constant('todo'))(); // todo | inProgress | done
  BoolColumn get offlineReady => boolean().withDefault(const Constant(false))();
  TextColumn get date => text()(); // AAAA-MM-JJ
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('Anomaly')
class Anomalies extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get missionId => text().references(Missions, #id)();
  IntColumn get segmentIndex => integer()();
  IntColumn get pk => integer()();
  TextColumn get type => text()(); // AnomalyType.name
  TextColumn get side =>
      text().withDefault(const Constant('right'))(); // right | left | median
  TextColumn get severity =>
      text().withDefault(const Constant('medium'))(); // low | medium | high
  TextColumn get comment => text().withDefault(const Constant(''))();
  TextColumn get photosJson => text().withDefault(const Constant('[]'))();
  TextColumn get source => text()(); // ia | manual  (BNF05)
  TextColumn get validatedBy => text()(); // matricule du validateur (BNF05)
  DateTimeColumn get createdAt => dateTime()();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
}

@DataClassName('Detection')
class Detections extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get missionId => text().references(Missions, #id)();
  IntColumn get pk => integer()();
  TextColumn get type => text()();
  RealColumn get confidence => real()();
  IntColumn get frameMs => integer()(); // position dans la vidéo
  TextColumn get status => text()
      .withDefault(const Constant('pending'))(); // pending | confirmed | rejected
  DateTimeColumn get createdAt => dateTime()();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
}

@DataClassName('SpeedMeasure')
class SpeedMeasures extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get missionId => text().references(Missions, #id)();
  IntColumn get segmentIndex => integer()();
  RealColumn get speedKmh => real()();
  BoolColumn get attached => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
}

@DataClassName('GpsPoint')
class GpsPoints extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get missionId => text().references(Missions, #id)();
  RealColumn get lat => real()();
  RealColumn get lng => real()();
  IntColumn get pk => integer()();
  DateTimeColumn get ts => dateTime()();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
}

@DataClassName('SyncItem')
class SyncItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get missionId => text()(); // id de mission (ou id de preuve pour kind = proof)
  TextColumn get kind => text()(); // video | anomalies | radar | track | proof
  TextColumn get detail => text().withDefault(const Constant(''))();
  TextColumn get filePath => text().nullable()();
  IntColumn get totalBytes => integer()();
  IntColumn get sentBytes => integer().withDefault(const Constant(0))();
  TextColumn get status => text()
      .withDefault(const Constant('pending'))(); // pending | sending | sent | failed
}

@DataClassName('WorkProof')
class WorkProofs extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get location => text()();
  TextColumn get requiredJson => text()(); // codes demandés par le décideur
  TextColumn get checklistJson =>
      text().withDefault(const Constant('[]'))(); // codes cochés
  TextColumn get afterPhotoPath => text().nullable()();
  TextColumn get status => text()
      .withDefault(const Constant('toVerify'))(); // toVerify | ready | sent
  @override
  Set<Column> get primaryKey => {id};
}
