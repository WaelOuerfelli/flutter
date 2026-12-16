/// Taille lisible : 1,85 Go / 3,0 Mo / 2 Ko.
String fmtBytes(int b) {
  if (b >= 1 << 30) return '${(b / (1 << 30)).toStringAsFixed(2)} Go';
  if (b >= 1 << 20) return '${(b / (1 << 20)).toStringAsFixed(1)} Mo';
  if (b >= 1 << 10) return '${(b / (1 << 10)).round()} Ko';
  return '$b o';
}
