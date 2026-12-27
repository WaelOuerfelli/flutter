import 'dart:convert';

import 'package:drift/drift.dart';

import '../../core/api/api_client.dart';
import '../../core/api/field_dtos.dart';
import '../../core/db/app_database.dart';
import 'photo_api_repository.dart';
import 'sync_queue_repository.dart';
import 'sync_transport.dart';
import '../works/work_proof_checklist.dart';
import 'video_api_repository.dart';

class ApiSyncTransport implements SyncTransport {
  ApiSyncTransport(this._db, this._api, this._photos, this._videos);

  final AppDatabase _db;
  final ApiClient _api;
  final PhotoApiRepository _photos;
  final VideoApiRepository _videos;

  @override
  Future<void> send(SyncItem item, void Function(int sent) onProgress) async {
    if (item.kind == 'video') {
      await _videos.upload(item, onProgress);
      return;
    }
    final missionLocalId = item.missionLocalId;
    if (item.kind == 'proof') {
      await _sendProof(item, onProgress);
      return;
    }
    if (missionLocalId == null) {
      throw StateError('Sync item ${item.id} has no local mission owner.');
    }
    final mission = await (_db.select(
      _db.missions,
    )..where((row) => row.id.equals(missionLocalId))).getSingleOrNull();
    final serverMissionId = mission?.serverId;
    if (serverMissionId == null || serverMissionId.isEmpty) {
      throw StateError('Mission $missionLocalId has no server UUID.');
    }
    final rawSnapshot = item.sourceSnapshotJson;
    if (rawSnapshot == null) {
      throw StateError(
        'Historical sync item ${item.id} has no source manifest and cannot be uploaded safely.',
      );
    }
    final snapshot = SyncSourceSnapshot.decode(rawSnapshot);
    final request = switch (item.kind) {
      'anomalies' => await _anomalyRequest(snapshot, missionLocalId),
      'radar' => await _radarRequest(snapshot, missionLocalId),
      'track' => await _trackRequest(snapshot, missionLocalId),
      _ => throw StateError('Unsupported sync item kind "${item.kind}".'),
    };
    final expected = _expectedItems(request);
    if (expected.isEmpty) {
      throw StateError('Sync item ${item.id} contains no uploadable records.');
    }

    final surveys =
        await (_db.select(_db.surveys)
              ..where((row) => row.missionId.equals(missionLocalId))
              ..orderBy([(row) => OrderingTerm.asc(row.startedAt)]))
            .get();
    if (surveys.isNotEmpty) {
      await _api.postJson(
        '/api/v1/me/missions/$serverMissionId/start',
        body: {'started_at': utcIso(surveys.first.startedAt)},
      );
    }

    final response = ApiClient.objectMap(
      await _api.postJson(
        '/api/v1/me/missions/$serverMissionId/sync',
        body: request.toJson(),
      ),
      'mission sync response',
    );
    if (ApiClient.requiredString(response, 'mission_id') != serverMissionId) {
      throw const FormatException(
        'Sync response has a different mission UUID.',
      );
    }
    _validateResults(response['items'], expected);
    onProgress(item.totalBytes);
  }

  Future<MissionSyncRequestDto> _anomalyRequest(
    SyncSourceSnapshot snapshot,
    String missionId,
  ) async {
    final ids = snapshot.sources['anomalies'] ?? const <int>[];
    final rows =
        await (_db.select(_db.anomalies)..where(
              (row) => row.id.isIn(ids) & row.missionId.equals(missionId),
            ))
            .get();
    final photosByAnomaly = await _photoIdsByAnomaly(snapshot);
    final surveys = await _surveyUuidsFor(
      rows.map((row) => row.surveyId).whereType<int>(),
      missionId,
    );
    final anomalies = <AnomalySyncDto>[];
    for (final row in rows) {
      final type = _anomalyType(row.type);
      final clientId = row.clientUuid;
      if (clientId == null || clientId.isEmpty) {
        throw StateError('Anomaly ${row.id} has no client UUID.');
      }
      final surveyId = row.surveyId == null ? null : surveys[row.surveyId];
      if (row.surveyId != null && surveyId == null) {
        throw StateError('Anomaly ${row.id} references an unavailable Survey.');
      }
      anomalies.add(
        AnomalySyncDto(
          id: clientId,
          surveyId: surveyId,
          anomalyType: type,
          pkM: row.pk,
          side: _side(row.side),
          severity: _severity(row.severity),
          comment: row.comment.isEmpty ? null : row.comment,
          reportedAt: row.createdAt,
          photoIds: photosByAnomaly[row.id] ?? const [],
        ),
      );
    }
    await _uploadPhotos(
      snapshot.links['anomalyPhotos']?.map((link) => link.relatedId).toSet() ??
          const {},
    );
    return MissionSyncRequestDto(anomalies: anomalies);
  }

  Future<MissionSyncRequestDto> _radarRequest(
    SyncSourceSnapshot snapshot,
    String missionId,
  ) async {
    final measureIds = snapshot.sources['speedMeasures'] ?? const <int>[];
    final pointIds = snapshot.sources['speedPoints'] ?? const <int>[];
    final measures =
        await (_db.select(_db.speedMeasures)
              ..where(
                (row) =>
                    row.id.isIn(measureIds) &
                    row.missionId.equals(missionId) &
                    row.attached.equals(true),
              )
              ..orderBy([
                (row) => OrderingTerm.asc(row.createdAt),
                (row) => OrderingTerm.asc(row.id),
              ]))
            .get();
    final points =
        await (_db.select(_db.speedPoints)..where(
              (row) => row.id.isIn(pointIds) & row.missionId.equals(missionId),
            ))
            .get();
    final measuresByPoint = <int, List<SpeedReadingSyncDto>>{};
    for (final measure in measures) {
      final pointId = measure.speedPointId;
      if (pointId == null) {
        throw StateError('Speed measure ${measure.id} has no speed point.');
      }
      measuresByPoint
          .putIfAbsent(pointId, () => [])
          .add(
            SpeedReadingSyncDto(
              speedKmh: measure.speedKmh,
              measuredAt: measure.measuredAt ?? measure.createdAt,
            ),
          );
    }
    final pointsDto = <SpeedPointSyncDto>[];
    for (final point in points) {
      final pk = point.pk;
      final pointMeasures = measuresByPoint[point.id] ?? const [];
      if (pk == null || pointMeasures.isEmpty) {
        throw StateError('Speed point ${point.id} has no PK or readings.');
      }
      pointsDto.add(
        SpeedPointSyncDto(
          id: point.clientUuid,
          pkM: pk,
          position: point.latitude == null || point.longitude == null
              ? null
              : GeoPointDto(
                  longitude: point.longitude!,
                  latitude: point.latitude!,
                ),
          readings: pointMeasures,
        ),
      );
    }
    return MissionSyncRequestDto(speedPoints: pointsDto);
  }

  Future<MissionSyncRequestDto> _trackRequest(
    SyncSourceSnapshot snapshot,
    String missionId,
  ) async {
    final gpsIds = snapshot.sources['gpsPoints'] ?? const <int>[];
    final detectionIds = snapshot.sources['detections'] ?? const <int>[];
    final outgoingSurveyIds = snapshot.sources['surveys'] ?? const <int>[];
    final gpsPoints =
        await (_db.select(_db.gpsPoints)
              ..where(
                (row) => row.id.isIn(gpsIds) & row.missionId.equals(missionId),
              )
              ..orderBy([
                (row) => OrderingTerm.asc(row.ts),
                (row) => OrderingTerm.asc(row.id),
              ]))
            .get();
    if (gpsPoints.length != gpsIds.toSet().length ||
        gpsPoints.any((point) => point.surveyId == null)) {
      throw StateError('Captured GPS sources changed before upload.');
    }
    final gpsCountsBySurvey = <int, int>{};
    for (final point in gpsPoints) {
      gpsCountsBySurvey.update(
        point.surveyId!,
        (count) => count + 1,
        ifAbsent: () => 1,
      );
    }
    if (gpsCountsBySurvey.values.any((count) => count < 2)) {
      throw StateError('A GPS track needs at least two captured points.');
    }
    final detections =
        await (_db.select(_db.detections)..where(
              (row) =>
                  row.id.isIn(detectionIds) & row.missionId.equals(missionId),
            ))
            .get();
    final surveyIds = {
      ...outgoingSurveyIds,
      ...gpsPoints.map((row) => row.surveyId).whereType<int>(),
      ...detections.map((row) => row.surveyId).whereType<int>(),
    };
    final surveys = surveyIds.isEmpty
        ? <Survey>[]
        : await (_db.select(_db.surveys)..where(
                (row) =>
                    row.id.isIn(surveyIds) & row.missionId.equals(missionId),
              ))
              .get();
    final pointsBySurvey = <int, List<GeoPointDto>>{};
    for (final point in gpsPoints) {
      final surveyId = point.surveyId;
      if (surveyId == null) continue;
      pointsBySurvey
          .putIfAbsent(surveyId, () => [])
          .add(GeoPointDto(longitude: point.lng, latitude: point.lat));
    }
    final surveyById = {for (final survey in surveys) survey.id: survey};
    final outgoingSurveys = [
      for (final surveyId in outgoingSurveyIds)
        if (surveyById[surveyId] case final survey?)
          SurveySyncDto(
            id: survey.clientUuid,
            startedAt: survey.startedAt,
            endedAt: survey.endedAt,
            gpsTrack: (pointsBySurvey[survey.id]?.length ?? 0) < 2
                ? null
                : GeoLineStringDto(pointsBySurvey[survey.id]!),
          ),
    ];
    final surveyUuids = {
      for (final survey in surveys) survey.id: survey.clientUuid,
    };
    final detectionDtos = [
      for (final row in detections)
        _detectionDto(row, surveyUuids[row.surveyId]),
    ];
    return MissionSyncRequestDto(
      surveys: outgoingSurveys,
      detections: detectionDtos,
    );
  }

  DetectionSyncDto _detectionDto(Detection row, String? surveyUuid) {
    final bboxJson = row.bboxJson;
    final clientUuid = row.clientUuid;
    if (bboxJson == null || surveyUuid == null || clientUuid == null) {
      throw StateError(
        'Detection ${row.id} has no bounding box, client UUID, or Survey UUID and cannot be uploaded.',
      );
    }
    final decoded = jsonDecode(bboxJson);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Invalid local detection bounding box.');
    }
    double dimension(String key) {
      final value = decoded[key];
      if (value is! num) {
        throw FormatException('Bounding box has no numeric "$key".');
      }
      return value.toDouble();
    }

    final reviewedAt = row.reviewedAt;
    return DetectionSyncDto(
      id: clientUuid,
      surveyId: surveyUuid,
      detectionType: row.type,
      modelVersion: row.modelVersion,
      confidence: row.confidence,
      bbox: BoundingBoxDto(
        x: dimension('x'),
        y: dimension('y'),
        width: dimension('width'),
        height: dimension('height'),
      ),
      pkM: row.pk,
      detectedAt: row.createdAt,
      status: switch (row.status) {
        'pending' || 'proposed' => 'proposed',
        'confirmed' => 'confirmed',
        'rejected' => 'rejected',
        _ => throw FormatException(
          'Unsupported detection status "${row.status}".',
        ),
      },
      reviewedAt: reviewedAt,
    );
  }

  Future<Map<int, List<String>>> _photoIdsByAnomaly(
    SyncSourceSnapshot snapshot,
  ) async {
    final links = snapshot.links['anomalyPhotos'] ?? const [];
    final photoIds = links.map((row) => row.relatedId).toSet().toList();
    final photos = await (_db.select(
      _db.photos,
    )..where((row) => row.id.isIn(photoIds))).get();
    final uuidById = {for (final photo in photos) photo.id: photo.clientUuid};
    final result = <int, List<String>>{};
    for (final link in links) {
      final uuid = uuidById[link.relatedId];
      if (uuid == null || uuid.isEmpty) {
        throw StateError('Photo ${link.relatedId} has no client UUID.');
      }
      result.putIfAbsent(link.sourceId, () => []).add(uuid);
    }
    return result;
  }

  Future<void> _uploadPhotos(Iterable<int> photoIds) async {
    for (final photoId in photoIds) {
      await _photos.uploadPhoto(photoId);
    }
  }

  Future<Map<int, String>> _surveyUuidsFor(
    Iterable<int> ids,
    String missionId,
  ) async {
    final values = ids.toSet().toList();
    if (values.isEmpty) return {};
    final rows =
        await (_db.select(_db.surveys)..where(
              (row) => row.id.isIn(values) & row.missionId.equals(missionId),
            ))
            .get();
    return {for (final row in rows) row.id: row.clientUuid};
  }

  Future<void> _sendProof(
    SyncItem item,
    void Function(int sent) onProgress,
  ) async {
    final proofId = item.workProofLocalId;
    if (proofId == null) {
      throw StateError('Proof sync item ${item.id} has no local proof owner.');
    }
    final proof = await (_db.select(
      _db.workProofs,
    )..where((row) => row.id.equals(proofId))).getSingleOrNull();
    if (proof == null ||
        proof.proofRequestServerId == null ||
        proof.clientProofUuid == null ||
        proof.submittedAt == null ||
        proof.latitude == null ||
        proof.longitude == null ||
        proof.checklistAnswersJson == null) {
      throw StateError('Proof $proofId is missing required server fields.');
    }
    final rawSnapshot = item.sourceSnapshotJson;
    if (rawSnapshot == null) {
      throw StateError(
        'Historical proof item ${item.id} has no source manifest and cannot be uploaded safely.',
      );
    }
    final snapshot = SyncSourceSnapshot.decode(rawSnapshot);
    final photoIds = snapshot.sources['proofPhotos'] ?? const <int>[];
    if (photoIds.isEmpty) {
      throw StateError('Proof $proofId has no linked photos.');
    }
    await _uploadPhotos(photoIds);
    final photoRows = await (_db.select(
      _db.photos,
    )..where((row) => row.id.isIn(photoIds))).get();
    final photoUuids = photoRows.map((row) => row.clientUuid).toList();
    if (photoUuids.length != photoIds.toSet().length ||
        photoUuids.any((id) => id.isEmpty)) {
      throw StateError('Proof $proofId has a missing linked photo.');
    }
    final checklist = decodeWorkProofChecklist(proof.requiredJson)
        .map((item) => item.code);
    final checked = (jsonDecode(proof.checklistJson) as List).cast<String>();
    final answers = {
      for (final code in checklist) code: checked.contains(code),
    };
    final response = ApiClient.objectMap(
      await _api.postJson(
        '/api/v1/me/proof-requests/${proof.proofRequestServerId}/proofs',
        body: ProofCreateDto(
          id: proof.clientProofUuid!,
          submittedAt: proof.submittedAt!,
          position: GeoPointDto(
            longitude: proof.longitude!,
            latitude: proof.latitude!,
          ),
          checklistAnswers: answers,
          photoIds: photoUuids,
          comment: proof.comment,
        ).toJson(),
      ),
      'proof submission response',
    );
    if (ApiClient.requiredString(response, 'id') != proof.clientProofUuid) {
      throw const FormatException('Proof response has a different UUID.');
    }
    await (_db.update(_db.workProofs)..where(
          (row) =>
              row.id.equals(proofId) &
              row.clientProofUuid.equals(proof.clientProofUuid!) &
              row.status.equals('ready'),
        ))
        .write(
          WorkProofsCompanion(
            serverProofStatus: Value(
              ApiClient.requiredString(response, 'status'),
            ),
          ),
        );
    onProgress(item.totalBytes);
  }

  List<(String, String)> _expectedItems(MissionSyncRequestDto request) => [
    for (final value in request.surveys) ('survey', value.id),
    for (final value in request.anomalies) ('anomaly', value.id),
    for (final value in request.detections) ('detection', value.id),
    for (final value in request.speedPoints) ('speed_point', value.id),
  ];

  void _validateResults(Object? rawItems, List<(String, String)> expected) {
    if (rawItems is! List) {
      throw const FormatException('Sync response has no items array.');
    }
    final received = <(String, String), String>{};
    for (final raw in rawItems) {
      final result = ApiClient.objectMap(raw, 'sync item result');
      final key = (
        ApiClient.requiredString(result, 'kind'),
        ApiClient.requiredString(result, 'id'),
      );
      final status = ApiClient.requiredString(result, 'status');
      if (status == 'rejected') {
        final error = result['error'];
        throw StateError('Server rejected $key: $error');
      }
      if (!const {'created', 'updated', 'unchanged'}.contains(status)) {
        throw FormatException('Unknown sync result status "$status".');
      }
      if (received.containsKey(key)) {
        throw FormatException('Duplicate sync result for $key.');
      }
      received[key] = status;
    }
    if (received.keys.toSet().difference(expected.toSet()).isNotEmpty ||
        expected.toSet().difference(received.keys.toSet()).isNotEmpty) {
      throw const FormatException('Sync response does not match sent records.');
    }
  }

  String _anomalyType(String value) => switch (value) {
    'fishtail' || 'fishtail_end' => 'fishtail_end',
    'unconnectedRail' || 'unconnected_guardrail' => 'unconnected_guardrail',
    'obstacle5m' || 'obstacle_under_5m' => 'obstacle_under_5m',
    'unpavedShoulder' || 'unpaved_shoulder' => 'unpaved_shoulder',
    'longCrossing' || 'crossing_over_12m' => 'crossing_over_12m',
    'leftTurnFromRight' || 'left_turn_from_right' => 'left_turn_from_right',
    _ => throw FormatException('Unsupported anomaly type "$value".'),
  };

  String _side(String value) => switch (value) {
    'left' || 'right' => value,
    _ => throw FormatException('Unsupported anomaly side "$value".'),
  };

  String _severity(String value) => switch (value) {
    'low' || 'medium' || 'high' => value,
    _ => throw FormatException('Unsupported severity "$value".'),
  };
}
