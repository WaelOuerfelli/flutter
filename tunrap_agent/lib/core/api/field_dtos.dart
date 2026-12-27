typedef JsonMap = Map<String, Object?>;

String utcIso(DateTime value) => value.toUtc().toIso8601String();

class GeoPointDto {
  const GeoPointDto({required this.longitude, required this.latitude});

  final double longitude;
  final double latitude;

  JsonMap toJson() => {
    'type': 'Point',
    'coordinates': [longitude, latitude],
  };
}

class GeoLineStringDto {
  GeoLineStringDto(List<GeoPointDto> points)
    : points = List.unmodifiable(points) {
    if (points.length < 2) {
      throw ArgumentError.value(
        points.length,
        'points',
        'At least two points required.',
      );
    }
  }

  final List<GeoPointDto> points;

  JsonMap toJson() => {
    'type': 'LineString',
    'coordinates': [
      for (final point in points) [point.longitude, point.latitude],
    ],
  };
}

class SurveySyncDto {
  const SurveySyncDto({
    required this.id,
    required this.startedAt,
    this.endedAt,
    this.gpsTrack,
    this.videoSizeBytes,
  });

  final String id;
  final DateTime startedAt;
  final DateTime? endedAt;
  final GeoLineStringDto? gpsTrack;
  final int? videoSizeBytes;

  JsonMap toJson() => {
    'id': id,
    'started_at': utcIso(startedAt),
    'ended_at': endedAt == null ? null : utcIso(endedAt!),
    'gps_track': gpsTrack?.toJson(),
    'video_size_bytes': videoSizeBytes,
  };
}

class AnomalySyncDto {
  const AnomalySyncDto({
    required this.id,
    required this.anomalyType,
    required this.severity,
    required this.reportedAt,
    this.surveyId,
    this.pkM,
    this.position,
    this.side,
    this.comment,
    this.photoIds = const [],
  });

  final String id;
  final String? surveyId;
  final String anomalyType;
  final int? pkM;
  final GeoPointDto? position;
  final String? side;
  final String severity;
  final String? comment;
  final DateTime reportedAt;
  final List<String> photoIds;

  JsonMap toJson() => {
    'id': id,
    'survey_id': surveyId,
    'anomaly_type': anomalyType,
    'pk_m': pkM,
    'position': position?.toJson(),
    'side': side,
    'severity': severity,
    'comment': comment,
    'reported_at': utcIso(reportedAt),
    'photo_ids': photoIds,
  };
}

class BoundingBoxDto {
  const BoundingBoxDto({
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });

  final double x;
  final double y;
  final double width;
  final double height;

  JsonMap toJson() => {'x': x, 'y': y, 'w': width, 'h': height};
}

class DetectionSyncDto {
  const DetectionSyncDto({
    required this.id,
    required this.surveyId,
    required this.detectionType,
    required this.confidence,
    required this.bbox,
    required this.detectedAt,
    required this.status,
    this.modelVersion,
    this.pkM,
    this.position,
    this.reviewedAt,
    this.reviewComment,
    this.anomalyId,
  });

  final String id;
  final String surveyId;
  final String detectionType;
  final String? modelVersion;
  final double confidence;
  final BoundingBoxDto bbox;
  final int? pkM;
  final GeoPointDto? position;
  final DateTime detectedAt;
  final String status;
  final DateTime? reviewedAt;
  final String? reviewComment;
  final String? anomalyId;

  JsonMap toJson() => {
    'id': id,
    'survey_id': surveyId,
    'detection_type': detectionType,
    'model_version': modelVersion,
    'confidence': confidence,
    'bbox': bbox.toJson(),
    'pk_m': pkM,
    'position': position?.toJson(),
    'detected_at': utcIso(detectedAt),
    'status': status,
    'reviewed_at': reviewedAt == null ? null : utcIso(reviewedAt!),
    'review_comment': reviewComment,
    'anomaly_id': anomalyId,
  };
}

class SpeedReadingSyncDto {
  const SpeedReadingSyncDto({required this.speedKmh, this.measuredAt});

  final double speedKmh;
  final DateTime? measuredAt;

  JsonMap toJson() => {
    'speed_kmh': speedKmh,
    'measured_at': measuredAt == null ? null : utcIso(measuredAt!),
  };
}

class SpeedPointSyncDto {
  const SpeedPointSyncDto({
    required this.id,
    required this.pkM,
    required this.readings,
    this.position,
  });

  final String id;
  final int pkM;
  final GeoPointDto? position;
  final List<SpeedReadingSyncDto> readings;

  JsonMap toJson() => {
    'id': id,
    'pk_m': pkM,
    'position': position?.toJson(),
    'readings': [for (final reading in readings) reading.toJson()],
  };
}

class MissionSyncRequestDto {
  const MissionSyncRequestDto({
    this.surveys = const [],
    this.anomalies = const [],
    this.detections = const [],
    this.speedPoints = const [],
    this.isFinal = false,
  });

  final List<SurveySyncDto> surveys;
  final List<AnomalySyncDto> anomalies;
  final List<DetectionSyncDto> detections;
  final List<SpeedPointSyncDto> speedPoints;
  final bool isFinal;

  JsonMap toJson() => {
    'surveys': [for (final value in surveys) value.toJson()],
    'anomalies': [for (final value in anomalies) value.toJson()],
    'detections': [for (final value in detections) value.toJson()],
    'speed_points': [for (final value in speedPoints) value.toJson()],
    'final': isFinal,
  };
}

class SyncItemResultDto {
  const SyncItemResultDto({
    required this.kind,
    required this.id,
    required this.status,
    this.error,
    this.warnings = const [],
  });

  final String kind;
  final String id;
  final String status;
  final JsonMap? error;
  final List<JsonMap> warnings;

  factory SyncItemResultDto.fromJson(JsonMap json) => SyncItemResultDto(
    kind: _requiredString(json, 'kind'),
    id: _requiredString(json, 'id'),
    status: _requiredString(json, 'status'),
    error: json['error'] is Map
        ? Map<String, Object?>.from(json['error'] as Map)
        : null,
    warnings: _objectList(json['warnings']),
  );
}

class MissionSyncResponseDto {
  const MissionSyncResponseDto({
    required this.missionId,
    required this.missionStatus,
    required this.syncedAt,
    required this.items,
  });

  final String missionId;
  final String missionStatus;
  final DateTime syncedAt;
  final List<SyncItemResultDto> items;

  factory MissionSyncResponseDto.fromJson(JsonMap json) =>
      MissionSyncResponseDto(
        missionId: _requiredString(json, 'mission_id'),
        missionStatus: _requiredString(json, 'mission_status'),
        syncedAt: DateTime.parse(_requiredString(json, 'synced_at')),
        items: [
          for (final item in _objectList(json['items']))
            SyncItemResultDto.fromJson(item),
        ],
      );
}

class VideoUploadRequestDto {
  const VideoUploadRequestDto({
    required this.sizeBytes,
    required this.contentType,
    required this.filename,
  });

  final int sizeBytes;
  final String contentType;
  final String filename;

  JsonMap toJson() => {
    'size_bytes': sizeBytes,
    'content_type': contentType,
    'filename': filename,
  };
}

class VideoUploadAuthorizationDto {
  const VideoUploadAuthorizationDto({
    required this.surveyId,
    required this.uploadUrl,
    required this.uploadMetadata,
    required this.maxSizeBytes,
    required this.expiresAt,
  });

  final String surveyId;
  final Uri uploadUrl;
  final Map<String, String> uploadMetadata;
  final int maxSizeBytes;
  final DateTime expiresAt;

  factory VideoUploadAuthorizationDto.fromJson(JsonMap json) {
    final metadata = json['upload_metadata'];
    if (metadata is! Map) {
      throw const FormatException('Invalid upload_metadata.');
    }
    return VideoUploadAuthorizationDto(
      surveyId: _requiredString(json, 'survey_id'),
      uploadUrl: Uri.parse(_requiredString(json, 'upload_url')),
      uploadMetadata: Map<String, String>.from(metadata),
      maxSizeBytes: _requiredInt(json, 'max_size_bytes'),
      expiresAt: DateTime.parse(_requiredString(json, 'expires_at')),
    );
  }
}

class ProofCreateDto {
  const ProofCreateDto({
    required this.id,
    required this.submittedAt,
    required this.position,
    required this.checklistAnswers,
    required this.photoIds,
    this.comment,
  });

  final String id;
  final DateTime submittedAt;
  final GeoPointDto position;
  final Map<String, bool> checklistAnswers;
  final List<String> photoIds;
  final String? comment;

  JsonMap toJson() => {
    'id': id,
    'submitted_at': utcIso(submittedAt),
    'position': position.toJson(),
    'checklist_answers': checklistAnswers,
    'comment': comment,
    'photo_ids': photoIds,
  };
}

String _requiredString(JsonMap json, String key) {
  final value = json[key];
  if (value is String && value.isNotEmpty) return value;
  throw FormatException('Missing or invalid "$key".');
}

int _requiredInt(JsonMap json, String key) {
  final value = json[key];
  if (value is int) return value;
  throw FormatException('Missing or invalid "$key".');
}

List<JsonMap> _objectList(Object? value) {
  if (value is! List) throw const FormatException('Expected an array.');
  return [
    for (final item in value)
      if (item is Map)
        Map<String, Object?>.from(item)
      else
        throw const FormatException('Expected an object in array.'),
  ];
}
