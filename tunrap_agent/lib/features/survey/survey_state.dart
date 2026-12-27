import 'detector.dart';

enum SurveyRecoveryStatus { none, available, inconsistent }

class SurveyGpsSnapshot {
  const SurveyGpsSnapshot({
    required this.latitude,
    required this.longitude,
    required this.timestamp,
    required this.accuracyMeters,
    required this.estimatedPk,
  });

  static const maxAge = Duration(seconds: 30);
  static const maxAccuracyMeters = 20.0;

  final double latitude;
  final double longitude;
  final DateTime timestamp;
  final double accuracyMeters;
  final int estimatedPk;

  bool isUsableAt(DateTime now) {
    final age = now.difference(timestamp);
    return latitude.isFinite &&
        longitude.isFinite &&
        latitude >= -90 &&
        latitude <= 90 &&
        longitude >= -180 &&
        longitude <= 180 &&
        accuracyMeters.isFinite &&
        accuracyMeters >= 0 &&
        accuracyMeters <= maxAccuracyMeters &&
        !age.isNegative &&
        age <= maxAge;
  }
}

class SurveyState {
  const SurveyState({
    this.recording = false,
    this.starting = false,
    this.surveyId,
    this.recoveryStatus = SurveyRecoveryStatus.none,
    this.elapsed = Duration.zero,
    this.pk,
    this.segment,
    this.speedKmh = 0,
    this.gpsSnapshot,
    this.pending,
    this.detectionCount = 0,
  });

  final bool recording;
  final bool starting;
  final int? surveyId;
  final SurveyRecoveryStatus recoveryStatus;
  final Duration elapsed;
  final int? pk; // mètres
  final int? segment; // indice de segment de 100 m
  final double speedKmh; // vitesse du véhicule (GPS)
  final SurveyGpsSnapshot? gpsSnapshot;
  final DetectedDefect? pending; // détection en attente de confirmation
  final int detectionCount;

  SurveyState copyWith({
    bool? recording,
    bool? starting,
    int? surveyId,
    bool clearSurveyId = false,
    SurveyRecoveryStatus? recoveryStatus,
    Duration? elapsed,
    int? pk,
    int? segment,
    double? speedKmh,
    SurveyGpsSnapshot? gpsSnapshot,
    DetectedDefect? pending,
    bool clearPending = false,
    int? detectionCount,
  }) => SurveyState(
    recording: recording ?? this.recording,
    starting: starting ?? this.starting,
    surveyId: clearSurveyId ? null : (surveyId ?? this.surveyId),
    recoveryStatus: recoveryStatus ?? this.recoveryStatus,
    elapsed: elapsed ?? this.elapsed,
    pk: pk ?? this.pk,
    segment: segment ?? this.segment,
    speedKmh: speedKmh ?? this.speedKmh,
    gpsSnapshot: gpsSnapshot ?? this.gpsSnapshot,
    pending: clearPending ? null : (pending ?? this.pending),
    detectionCount: detectionCount ?? this.detectionCount,
  );
}
