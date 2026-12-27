import '../../core/domain/anomaly_type.dart';

/// Données transmises à la fiche anomalie (A5) : où et quoi.
class AnomalyDraft {
  const AnomalyDraft({
    required this.missionId,
    required this.surveyId,
    required this.pk,
    required this.segmentIndex,
    this.type,
  });
  final String missionId;
  final int surveyId;
  final int pk; // mètres
  final int segmentIndex;
  final AnomalyType? type;
}
