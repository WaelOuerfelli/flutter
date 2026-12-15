import 'package:material_ui/material_ui.dart';

class AppColors {
  static const indigo = Color(0xFF4F46E5);
  static const navy = Color(0xFF0F1B3D);
  static const bg = Color(0xFFF5F6FA);
  static const border = Color(0xFFE3E6EF);
}

ThemeData buildTheme(Locale locale) {
  final font = locale.languageCode == 'ar'
      ? 'NotoKufiArabic'
      : 'InstrumentSans';

  return ThemeData(
    useMaterial3: true,
    fontFamily: font,
    scaffoldBackgroundColor: AppColors.bg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.indigo,
      primary: AppColors.indigo,
    ),
    textTheme: ThemeData.light().textTheme.apply(
      fontFamily: font,
      bodyColor: AppColors.navy,
      displayColor: AppColors.navy,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.border),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
  );
}
