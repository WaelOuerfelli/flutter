import '../../core/db/app_database.dart';

/// Indicateurs pour le critère « Précision de l'IA » du pilote (tableau 4.1).
class AiStats {
  const AiStats({
    required this.confirmed,
    required this.rejected,
    required this.pending,
    required this.manual,
  });
  final int confirmed, rejected, pending, manual;

  /// Part des détections IA confirmées par l'agent.
  double get confirmationRate =>
      (confirmed + rejected) == 0 ? 0 : confirmed / (confirmed + rejected);

  /// Part des anomalies ajoutées à la main (= ce que l'IA a oublié).
  double get missedRate =>
      (manual + confirmed) == 0 ? 0 : manual / (manual + confirmed);
}

Future<AiStats> loadAiStats(AppDatabase db, String missionId) async {
  final dets = await (db.select(db.detections)
        ..where((d) => d.missionId.equals(missionId)))
      .get();
  final manual = await (db.select(db.anomalies)
        ..where((a) => a.missionId.equals(missionId))
        ..where((a) => a.source.equals('manual')))
      .get();
      int count(String s) => dets.where((d) => d.status == s).length;
  return AiStats(
    confirmed: count('confirmed'),
    rejected: count('rejected'),
    pending: count('pending'),
    manual: manual.length,
  );
}
