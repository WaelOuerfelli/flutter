import 'detector.dart';

enum SurveyRecoveryStatus { none, available, inconsistent }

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
    pending: clearPending ? null : (pending ?? this.pending),
    detectionCount: detectionCount ?? this.detectionCount,
  );
}
