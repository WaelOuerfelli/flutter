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
      'TunRAP Lite · application de l\'agent de terrain ONSR';

  @override
  String get offlineNote =>
      'Identifiants gardés sur l\'appareil : connexion possible sans réseau';

  @override
  String get errBadge => 'Matricule inconnu';

  @override
  String get errPin => 'Code PIN incorrect';

  @override
  String get logout => 'Déconnexion';

  @override
  String get missionsToday => 'Missions du jour';

  @override
  String get statusInProgress => 'En cours';

  @override
  String get statusToDo => 'À relever';

  @override
  String get statusDone => 'Terminé';

  @override
  String get statKm => 'km relevés';

  @override
  String get statAnomalies => 'anomalies';

  @override
  String get statMissions => 'missions';

  @override
  String get startSurveyBtn => 'Démarrer le relevé';

  @override
  String get segmentsWord => 'segments';
}
