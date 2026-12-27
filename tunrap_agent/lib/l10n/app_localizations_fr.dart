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

  @override
  String get toSurveyKm => 'à relever';

  @override
  String get speedLimitLabel => 'limite';

  @override
  String get offlineReadyTitle => 'Mission prête hors-ligne';

  @override
  String get offlineNotReadyTitle => 'Mission non téléchargée';

  @override
  String get offlineHint => 'Cartes, segments, relevés';

  @override
  String get downloadMission => 'Télécharger la mission';

  @override
  String get downloading => 'Téléchargement des cartes…';

  @override
  String get downloadFailed => 'Échec du téléchargement (réseau ?)';

  @override
  String get checklistTitle => 'CHECKLIST AVANT DÉPART';

  @override
  String get chk1 => 'Caméra fixée, IA de détection calibrée';

  @override
  String get chk2 => 'Cartes mémoire vides';

  @override
  String get chk3 => 'Radar et agents présents';

  @override
  String get chk4 => 'Gilets et équipements';

  @override
  String get chk5 => 'Batterie du téléphone > 80 %';

  @override
  String get startLabel => 'Démarrer';

  @override
  String get checkedLabel => 'vérifiés';

  @override
  String get offlineDownloadUnavailable =>
      'Le téléchargement hors ligne sera disponible après configuration d\'une source cartographique autorisée.';

  @override
  String get missionAlreadyDone =>
      'Cette mission est terminée. Elle est disponible uniquement en consultation.';

  @override
  String get aiVision => 'Vision IA';

  @override
  String get offlineBadge => 'Hors-ligne';

  @override
  String get anomaliesFound => 'Anomalies relevées';

  @override
  String get aiHint => 'Détectées par l\'IA, validées par l\'agent';

  @override
  String get vehicleLabel => 'VÉHICULE';

  @override
  String get limitLabel => 'LIMITE';

  @override
  String get noActiveMission =>
      'Choisissez et préparez une mission dans l\'onglet Missions.';

  @override
  String get surveyRecoveryTitle => 'Collecte interrompue';

  @override
  String get resumeSurveyLabel => 'Reprendre la collecte';

  @override
  String get closeSurveyLabel => 'Clôturer la collecte';

  @override
  String get multipleOpenSurveysMessage =>
      'Plusieurs collectes sont restées ouvertes. Clôturez-les individuellement avant de reprendre.';

  @override
  String get surveyResumeUnavailable =>
      'Cette collecte n\'est plus disponible pour reprise.';

  @override
  String get surveyAlreadyActive =>
      'Une collecte est déjà active ou en cours de démarrage.';

  @override
  String get confirmBtn => 'Confirmer';

  @override
  String get rejectBtn => 'Rejeter';

  @override
  String get radarLabel => 'Radar';

  @override
  String get vehiclesWord => 'véhicules';

  @override
  String get locationDenied => 'Autorisation de localisation refusée.';

  @override
  String get cameraError => 'Caméra indisponible';

  @override
  String get videoSaved => 'Vidéo enregistrée sur le téléphone';

  @override
  String get anomalyTitle => 'Fiche anomalie';

  @override
  String get savedOfflineHint => 'enregistré hors-ligne';

  @override
  String get typeLabel => 'TYPE D\'ANOMALIE';

  @override
  String get sideLabel => 'CÔTÉ DE LA ROUTE';

  @override
  String get sideRight => 'Droit';

  @override
  String get sideLeft => 'Gauche';

  @override
  String get sideMedian => 'Terre-plein';

  @override
  String get severityLabel => 'GRAVITÉ ESTIMÉE';

  @override
  String get sevLow => 'Faible';

  @override
  String get sevMedium => 'Moyenne';

  @override
  String get sevHigh => 'Élevée';

  @override
  String get commentLabel => 'COMMENTAIRE';

  @override
  String get addPhoto => 'Ajouter une photo';

  @override
  String get saveAnomaly => 'Enregistrer l\'anomalie';

  @override
  String get saveAnomalyFailed =>
      'Impossible d\'enregistrer l\'anomalie. Vérifiez les données locales et réessayez.';

  @override
  String get photoSaveFailed =>
      'Impossible d\'enregistrer la photo. Vérifiez l\'espace disponible et réessayez.';

  @override
  String get photoCleanupFailed =>
      'L\'enregistrement a échoué et certains fichiers temporaires n\'ont pas pu être nettoyés.';

  @override
  String get proofPhotoMissing =>
      'Le fichier de la photo après travaux est introuvable. La preuve ne peut pas être préparée.';

  @override
  String get proofSaveFailed =>
      'Impossible de préparer ou modifier la preuve. Les données locales sont conservées; réessayez.';

  @override
  String get photosWord => 'PHOTOS';

  @override
  String get speedsTitle => 'Mesures de vitesse';

  @override
  String get speedsSubtitle => 'Avec la garde nationale · cinémomètre';

  @override
  String get v85Caption =>
      'V85 · vitesse sous laquelle roulent 85 % des véhicules';

  @override
  String get meanLabel => 'moyenne';

  @override
  String get maxLabel => 'maximum';

  @override
  String get distributionTitle => 'RÉPARTITION DES VITESSES (KM/H)';

  @override
  String get newMeasure => 'Nouvelle mesure (km/h)';

  @override
  String get addBtn => 'Ajouter';

  @override
  String get attachBtn => 'Valider et rattacher au segment';

  @override
  String get invalidSpeed => 'Vitesse invalide (5 à 200 km/h)';

  @override
  String get radarNewLotHint =>
      'La prochaine mesure ouvrira un nouveau lot radar.';

  @override
  String get radarMultipleOpenLots =>
      'Plusieurs lots radar sont ouverts pour cette mission. Aucune saisie ni clôture n\'est possible avant résolution.';

  @override
  String get radarLotInconsistent =>
      'Les lots radar contiennent des associations incohérentes. Vérifiez les données locales avant de continuer.';

  @override
  String get radarSaveFailed =>
      'Impossible d\'enregistrer la mesure radar. Les données existantes sont conservées; réessayez.';

  @override
  String get radarCloseFailed =>
      'Impossible de clôturer ce lot radar. Réessayez.';

  @override
  String get radarGpsUnavailable =>
      'Position non associée : fix absent, âgé de plus de 30 s ou précision supérieure à 20 m. PK et coordonnées laissés vides.';

  @override
  String get radarApproximatePk =>
      'PK estimé par projection en ligne droite (non précis)';

  @override
  String get radarLoadFailed =>
      'Impossible de charger les lots radar. Vérifiez la base locale avant de continuer.';

  @override
  String get radarAppTimestampHint =>
      'L\'heure est celle de la saisie dans l\'application, pas une heure fournie par le radar.';

  @override
  String get syncTitle => 'Synchronisation';

  @override
  String get syncSubtitle => 'Envoi des relevés vers le serveur ONSR';

  @override
  String get pendingWord => 'en attente';

  @override
  String get onlineBadge => 'En ligne';

  @override
  String get toSendLabel => 'à envoyer';

  @override
  String get connLost => 'Connexion perdue';

  @override
  String get connLostMsg =>
      'Les éléments non envoyés restent dans le téléphone : rien n\'est perdu. Réessayez dès que le réseau revient.';

  @override
  String get syncFailed =>
      'La synchronisation locale a échoué. Les éléments non envoyés restent dans la file.';

  @override
  String get queueTitle => 'FILE D\'ENVOI';

  @override
  String get sentLabel => 'Envoyé';

  @override
  String get retryBtn => 'Réessayer';

  @override
  String get syncBtn => 'Synchroniser';

  @override
  String get nothingToSend => 'Rien à envoyer';

  @override
  String get lastSyncLabel => 'Dernière synchro';

  @override
  String get kindVideo => 'Vidéos géolocalisées';

  @override
  String get kindAnomalies => 'Anomalies et photos';

  @override
  String get kindRadar => 'Mesures radar';

  @override
  String get kindTrack => 'Trace GPS et détections';

  @override
  String get kindProof => 'Preuve de travaux';

  @override
  String get worksTitle => 'Travaux';

  @override
  String get proofTitle => 'Preuve de travaux';

  @override
  String get proofRequestedBy => 'Demandée par le gouverneur · suivi M6';

  @override
  String get toVerifyBadge => 'À vérifier';

  @override
  String get readyBadge => 'Prête à envoyer';

  @override
  String get sentBadge => 'Envoyée';

  @override
  String get beforeCaption => 'AVANT · 2022';

  @override
  String get afterCaption => 'APRÈS · photo du jour';

  @override
  String get conformityLabel => 'CONFORMITÉ';

  @override
  String get wPlateau => 'Hauteur du plateau conforme';

  @override
  String get wMarquage => 'Marquage blanc visible';

  @override
  String get wPanneaux => 'Panneaux en place';

  @override
  String get wEclairage => 'Éclairage du passage';

  @override
  String get takePhoto => 'Prendre la photo';

  @override
  String get sendProof => 'Envoyer la preuve';

  @override
  String get noProofs => 'Aucune preuve demandée.';

  @override
  String get refreshProofRequests => 'Actualiser les demandes de preuve';

  @override
  String get proofRequestRefreshFailed =>
      'Impossible d\'actualiser les demandes. Les données locales sont conservées.';
}
