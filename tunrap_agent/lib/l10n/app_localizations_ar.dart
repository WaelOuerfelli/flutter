// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'TunRAP Lite';

  @override
  String get tabMissions => 'المهام';

  @override
  String get tabSurvey => 'المسح';

  @override
  String get tabSync => 'المزامنة';

  @override
  String get tabWorks => 'الأشغال';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get badge => 'رقم التسجيل';

  @override
  String get pin => 'الرمز السري';

  @override
  String get myMissions => 'مهامي';

  @override
  String get loginTitle => 'طرق أكثر أمانًا، تُمسح بلمسة واحدة.';

  @override
  String get loginSubtitle =>
      'TunRAP Lite · تطبيق عون الميدان – المرصد الوطني لسلامة المرور';

  @override
  String get offlineNote =>
      'بيانات الدخول محفوظة على الجهاز: الاتصال ممكن دون شبكة';

  @override
  String get errBadge => 'رقم التسجيل غير معروف';

  @override
  String get errPin => 'الرمز السري غير صحيح';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get missionsToday => 'مهام اليوم';

  @override
  String get statusInProgress => 'جارية';

  @override
  String get statusToDo => 'للمسح';

  @override
  String get statusDone => 'منتهية';

  @override
  String get statKm => 'كم ممسوحة';

  @override
  String get statAnomalies => 'عيوب';

  @override
  String get statMissions => 'مهام';

  @override
  String get startSurveyBtn => 'بدء المسح';

  @override
  String get segmentsWord => 'مقاطع';
}
