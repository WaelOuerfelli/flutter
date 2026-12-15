/// Types d'anomalies de l'écran A4 (libellés FR / AR).
/// On stocke `name` en base (ex. 'fishtail'). L'ordre doit rester celui de labels.txt du modèle IA (étape 11).
enum AnomalyType {
  fishtail('Queue de carpe', 'نهاية حاجز بشكل ذيل سمكة'),
  unconnectedRail('Glissière non raccordée', 'حاجز أمان غير موصول'),
  obstacle5m('Obstacle à moins de 5 m', 'عائق على بعد أقل من 5 م'),
  unpavedShoulder('Accotement non revêtu', 'حافة طريق غير معبّدة'),
  longCrossing('Traversée de plus de 12 m', 'عبور يتجاوز 12 م'),
  leftTurnFromRight('Tourne-à-gauche par la droite', 'منعطف لليسار عبر اليمين');

  const AnomalyType(this.fr, this.ar);
  final String fr;
  final String ar;

  String get code => name;
  String label(String lang) => lang == 'ar' ? ar : fr;
  static AnomalyType fromCode(String c) => values.byName(c);
}
