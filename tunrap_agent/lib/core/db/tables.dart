import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

@DataClassName('Agent')
class Agents extends Table {
  TextColumn get badge => text()();
  TextColumn get fullName => text()();
  TextColumn get pinHash => text()();
  TextColumn get salt => text()();

  @override
  Set<Column> get primaryKey => {badge};
}

@DataClassName('Mission')
@TableIndex(name: 'missions_server_id_uq', columns: {#serverId}, unique: true)
class Missions extends Table {
  TextColumn get id => text()();
  TextColumn get serverId => text().nullable()();
  TextColumn get route => text()();
  TextColumn get label => text()();
  IntColumn get fromPk => integer()();
  IntColumn get toPk => integer()();
  RealColumn get startLat => real()();
  RealColumn get startLng => real()();
  RealColumn get endLat => real()();
  RealColumn get endLng => real()();
  IntColumn get totalSegments => integer()();
  IntColumn get doneSegments => integer().withDefault(const Constant(0))();
  IntColumn get speedLimit => integer().withDefault(const Constant(90))();
  TextColumn get status => text().withDefault(const Constant('todo'))();
  BoolColumn get offlineReady => boolean().withDefault(const Constant(false))();
  TextColumn get date => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@TableIndex(name: 'anomalies_mission_id_idx', columns: {#missionId})
@TableIndex(
  name: 'anomalies_client_uuid_uq',
  columns: {#clientUuid},
  unique: true,
)
@TableIndex(name: 'anomalies_survey_id_idx', columns: {#surveyId})
class Anomalies extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get missionId => text().references(Missions, #id)();
  TextColumn get clientUuid =>
      text().nullable().clientDefault(() => const Uuid().v4())();
  IntColumn get surveyId => integer().nullable().references(
    Surveys,
    #id,
    onDelete: KeyAction.restrict,
  )();
  IntColumn get segmentIndex => integer()();
  IntColumn get pk => integer()();
  TextColumn get type => text()();
  TextColumn get side => text().withDefault(const Constant('right'))();
  TextColumn get severity => text().withDefault(const Constant('medium'))();
  TextColumn get comment => text().withDefault(const Constant(''))();
  TextColumn get photosJson => text().withDefault(const Constant('[]'))();
  TextColumn get source => text()();
  TextColumn get validatedBy => text()();
  DateTimeColumn get createdAt => dateTime()();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
}

@TableIndex(name: 'detections_mission_id_idx', columns: {#missionId})
@TableIndex(
  name: 'detections_client_uuid_uq',
  columns: {#clientUuid},
  unique: true,
)
@TableIndex(name: 'detections_survey_id_idx', columns: {#surveyId})
class Detections extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get missionId => text().references(Missions, #id)();
  TextColumn get clientUuid =>
      text().nullable().clientDefault(() => const Uuid().v4())();
  IntColumn get surveyId => integer().nullable().references(
    Surveys,
    #id,
    onDelete: KeyAction.restrict,
  )();
  TextColumn get bboxJson => text().nullable()();
  TextColumn get modelVersion => text().nullable()();
  DateTimeColumn get reviewedAt => dateTime().nullable()();
  IntColumn get pk => integer()();
  TextColumn get type => text()();
  RealColumn get confidence => real()();
  IntColumn get frameMs => integer()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  DateTimeColumn get createdAt => dateTime()();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
}

@TableIndex(name: 'speed_measures_mission_id_idx', columns: {#missionId})
@TableIndex(name: 'speed_measures_speed_point_id_idx', columns: {#speedPointId})
class SpeedMeasures extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get missionId => text().references(Missions, #id)();
  IntColumn get speedPointId => integer().nullable().references(
    SpeedPoints,
    #id,
    onDelete: KeyAction.restrict,
  )();
  IntColumn get segmentIndex => integer()();
  RealColumn get speedKmh => real()();
  BoolColumn get attached => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get measuredAt => dateTime().nullable()();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
}

@TableIndex(name: 'gps_points_mission_id_idx', columns: {#missionId})
@TableIndex(name: 'gps_points_survey_id_idx', columns: {#surveyId})
class GpsPoints extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get missionId => text().references(Missions, #id)();
  IntColumn get surveyId => integer().nullable().references(
    Surveys,
    #id,
    onDelete: KeyAction.restrict,
  )();
  RealColumn get lat => real()();
  RealColumn get lng => real()();
  IntColumn get pk => integer()();
  DateTimeColumn get ts => dateTime()();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
}

@TableIndex(name: 'sync_items_mission_local_id_idx', columns: {#missionLocalId})
@TableIndex(name: 'sync_items_survey_local_id_idx', columns: {#surveyLocalId})
@TableIndex(
  name: 'sync_items_work_proof_local_id_idx',
  columns: {#workProofLocalId},
)
class SyncItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get missionId => text()();
  TextColumn get missionLocalId => text().nullable().references(
    Missions,
    #id,
    onDelete: KeyAction.restrict,
  )();
  IntColumn get surveyLocalId => integer().nullable().references(
    Surveys,
    #id,
    onDelete: KeyAction.restrict,
  )();
  TextColumn get workProofLocalId => text().nullable().references(
    WorkProofs,
    #id,
    onDelete: KeyAction.restrict,
  )();
  TextColumn get kind => text()();
  TextColumn get detail => text().withDefault(const Constant(''))();
  TextColumn get filePath => text().nullable()();
  TextColumn get sourceSnapshotJson => text().nullable()();
  IntColumn get totalBytes => integer()();
  IntColumn get sentBytes => integer().withDefault(const Constant(0))();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  IntColumn get attemptCount => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get lastAttemptAt => dateTime().nullable()();
  DateTimeColumn get nextAttemptAt => dateTime().nullable()();
}

@TableIndex(
  name: 'work_proofs_request_server_id_uq',
  columns: {#proofRequestServerId},
  unique: true,
)
@TableIndex(
  name: 'work_proofs_client_proof_uuid_uq',
  columns: {#clientProofUuid},
  unique: true,
)
class WorkProofs extends Table {
  TextColumn get id => text()();
  TextColumn get proofRequestServerId => text().nullable()();
  TextColumn get clientProofUuid => text().nullable()();
  TextColumn get title => text()();
  TextColumn get location => text()();
  TextColumn get requiredJson => text()();
  TextColumn get checklistJson => text().withDefault(const Constant('[]'))();
  TextColumn get afterPhotoPath => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('toVerify'))();
  DateTimeColumn get submittedAt => dateTime().nullable()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  TextColumn get comment => text().nullable()();
  TextColumn get checklistAnswersJson => text().nullable()();
  TextColumn get serverProofStatus => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@TableIndex(
  name: 'surveys_client_uuid_uq',
  columns: {#clientUuid},
  unique: true,
)
@TableIndex(name: 'surveys_mission_id_idx', columns: {#missionId})
class Surveys extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get clientUuid => text().clientDefault(() => const Uuid().v4())();
  TextColumn get missionId =>
      text().references(Missions, #id, onDelete: KeyAction.restrict)();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();
}

@TableIndex(name: 'photos_client_uuid_uq', columns: {#clientUuid}, unique: true)
@TableIndex(name: 'photos_local_path_uq', columns: {#localPath}, unique: true)
class Photos extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get clientUuid => text().clientDefault(() => const Uuid().v4())();
  TextColumn get localPath => text()();
  TextColumn get contentType => text().nullable()();
  IntColumn get sizeBytes => integer().nullable()();
  DateTimeColumn get takenAt => dateTime().nullable()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  TextColumn get stage => text().nullable()();
  TextColumn get uploadStatus =>
      text().withDefault(const Constant('pending'))();
}

@TableIndex(
  name: 'speed_points_client_uuid_uq',
  columns: {#clientUuid},
  unique: true,
)
@TableIndex(name: 'speed_points_mission_id_idx', columns: {#missionId})
@TableIndex(name: 'speed_points_survey_id_idx', columns: {#surveyId})
class SpeedPoints extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get clientUuid => text().clientDefault(() => const Uuid().v4())();
  TextColumn get missionId =>
      text().references(Missions, #id, onDelete: KeyAction.restrict)();
  IntColumn get surveyId => integer().nullable().references(
    Surveys,
    #id,
    onDelete: KeyAction.restrict,
  )();
  IntColumn get pk => integer().nullable()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();
}

@TableIndex(name: 'anomaly_photos_photo_id_idx', columns: {#photoId})
class AnomalyPhotos extends Table {
  IntColumn get anomalyId =>
      integer().references(Anomalies, #id, onDelete: KeyAction.restrict)();
  IntColumn get photoId =>
      integer().references(Photos, #id, onDelete: KeyAction.restrict)();

  @override
  Set<Column> get primaryKey => {anomalyId, photoId};
}

@TableIndex(name: 'proof_photos_photo_id_idx', columns: {#photoId})
class ProofPhotos extends Table {
  TextColumn get workProofId =>
      text().references(WorkProofs, #id, onDelete: KeyAction.restrict)();
  IntColumn get photoId =>
      integer().references(Photos, #id, onDelete: KeyAction.restrict)();

  @override
  Set<Column> get primaryKey => {workProofId, photoId};
}

@TableIndex(
  name: 'sync_item_dependencies_depends_on_idx',
  columns: {#dependsOnSyncItemId},
)
class SyncItemDependencies extends Table {
  @ReferenceName('dependentItems')
  IntColumn get syncItemId =>
      integer().references(SyncItems, #id, onDelete: KeyAction.restrict)();
  @ReferenceName('prerequisiteItems')
  IntColumn get dependsOnSyncItemId =>
      integer().references(SyncItems, #id, onDelete: KeyAction.restrict)();

  @override
  Set<Column> get primaryKey => {syncItemId, dependsOnSyncItemId};

  @override
  List<String> get customConstraints => [
    'CHECK (sync_item_id <> depends_on_sync_item_id)',
  ];
}
