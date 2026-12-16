// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'TunRAP Lite';

  @override
  String get tabMissions => 'Missions';

  @override
  String get tabSurvey => 'Relevé';

  @override
  String get tabSync => 'Synchro';

  @override
  String get tabWorks => 'Travaux';

  @override
  String get login => 'Se connecter';

  @override
  String get badge => 'Matricule';

  @override
  String get pin => 'Code PIN';

  @override
  String get myMissions => 'Mes missions';

  @override
  String get loginTitle => 'Des routes plus sûres, relevées en un geste.';

  @override
  String get loginSubtitle =>
      'TunRAP Lite · Application de l\'agent de terrain ONSR';

  @override
  String get offlineNote =>
      'Identifiants gardés sur l\'appareil : connexion possible sans réseau';

  @override
  String get errBadge => 'Matricule inconnu';

  @override
  String get errPin => 'Code PIN incorrect';

  @override
  String get errGeneric => 'Une erreur est survenue. Réessayez.';

  @override
  String get logout => 'Déconnexion';
}
