/// Les PK sont stockés en mètres (int). Affichage : 467420 -> '467+420'.
String formatPk(int meters) {
  final km = meters ~/ 1000;
  final m = (meters % 1000).toString().padLeft(3, '0');
  return '$km+$m';
}
