import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In fr, this message translates to:
  /// **'TunRAP Lite'**
  String get appTitle;

  /// No description provided for @tabMissions.
  ///
  /// In fr, this message translates to:
  /// **'Missions'**
  String get tabMissions;

  /// No description provided for @tabSurvey.
  ///
  /// In fr, this message translates to:
  /// **'Relevé'**
  String get tabSurvey;

  /// No description provided for @tabSync.
  ///
  /// In fr, this message translates to:
  /// **'Synchro'**
  String get tabSync;

  /// No description provided for @tabWorks.
  ///
  /// In fr, this message translates to:
  /// **'Travaux'**
  String get tabWorks;

  /// No description provided for @login.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter'**
  String get login;

  /// No description provided for @badge.
  ///
  /// In fr, this message translates to:
  /// **'Matricule'**
  String get badge;

  /// No description provided for @pin.
  ///
  /// In fr, this message translates to:
  /// **'Code PIN'**
  String get pin;

  /// No description provided for @myMissions.
  ///
  /// In fr, this message translates to:
  /// **'Mes missions'**
  String get myMissions;

  /// No description provided for @loginTitle.
  ///
  /// In fr, this message translates to:
  /// **'Des routes plus sûres, relevées en un geste.'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'TunRAP Lite · application de l\'agent de terrain ONSR'**
  String get loginSubtitle;

  /// No description provided for @offlineNote.
  ///
  /// In fr, this message translates to:
  /// **'Identifiants gardés sur l\'appareil : connexion possible sans réseau'**
  String get offlineNote;

  /// No description provided for @errBadge.
  ///
  /// In fr, this message translates to:
  /// **'Matricule inconnu'**
  String get errBadge;

  /// No description provided for @errPin.
  ///
  /// In fr, this message translates to:
  /// **'Code PIN incorrect'**
  String get errPin;

  /// No description provided for @logout.
  ///
  /// In fr, this message translates to:
  /// **'Déconnexion'**
  String get logout;

  /// No description provided for @missionsToday.
  ///
  /// In fr, this message translates to:
  /// **'Missions du jour'**
  String get missionsToday;

  /// No description provided for @statusInProgress.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get statusInProgress;

  /// No description provided for @statusToDo.
  ///
  /// In fr, this message translates to:
  /// **'À relever'**
  String get statusToDo;

  /// No description provided for @statusDone.
  ///
  /// In fr, this message translates to:
  /// **'Terminé'**
  String get statusDone;

  /// No description provided for @statKm.
  ///
  /// In fr, this message translates to:
  /// **'km relevés'**
  String get statKm;

  /// No description provided for @statAnomalies.
  ///
  /// In fr, this message translates to:
  /// **'anomalies'**
  String get statAnomalies;

  /// No description provided for @statMissions.
  ///
  /// In fr, this message translates to:
  /// **'missions'**
  String get statMissions;

  /// No description provided for @startSurveyBtn.
  ///
  /// In fr, this message translates to:
  /// **'Démarrer le relevé'**
  String get startSurveyBtn;

  /// No description provided for @segmentsWord.
  ///
  /// In fr, this message translates to:
  /// **'segments'**
  String get segmentsWord;

  /// No description provided for @toSurveyKm.
  ///
  /// In fr, this message translates to:
  /// **'à relever'**
  String get toSurveyKm;

  /// No description provided for @speedLimitLabel.
  ///
  /// In fr, this message translates to:
  /// **'limite'**
  String get speedLimitLabel;

  /// No description provided for @offlineReadyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mission prête hors-ligne'**
  String get offlineReadyTitle;

  /// No description provided for @offlineNotReadyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mission non téléchargée'**
  String get offlineNotReadyTitle;

  /// No description provided for @offlineHint.
  ///
  /// In fr, this message translates to:
  /// **'Cartes, segments, relevés'**
  String get offlineHint;

  /// No description provided for @downloadMission.
  ///
  /// In fr, this message translates to:
  /// **'Télécharger la mission'**
  String get downloadMission;

  /// No description provided for @downloading.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement des cartes…'**
  String get downloading;

  /// No description provided for @downloadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Échec du téléchargement (réseau ?)'**
  String get downloadFailed;

  /// No description provided for @checklistTitle.
  ///
  /// In fr, this message translates to:
  /// **'CHECKLIST AVANT DÉPART'**
  String get checklistTitle;

  /// No description provided for @chk1.
  ///
  /// In fr, this message translates to:
  /// **'Caméra fixée, IA de détection calibrée'**
  String get chk1;

  /// No description provided for @chk2.
  ///
  /// In fr, this message translates to:
  /// **'Cartes mémoire vides'**
  String get chk2;

  /// No description provided for @chk3.
  ///
  /// In fr, this message translates to:
  /// **'Radar et agents présents'**
  String get chk3;

  /// No description provided for @chk4.
  ///
  /// In fr, this message translates to:
  /// **'Gilets et équipements'**
  String get chk4;

  /// No description provided for @chk5.
  ///
  /// In fr, this message translates to:
  /// **'Batterie du téléphone > 80 %'**
  String get chk5;

  /// No description provided for @startLabel.
  ///
  /// In fr, this message translates to:
  /// **'Démarrer'**
  String get startLabel;

  /// No description provided for @checkedLabel.
  ///
  /// In fr, this message translates to:
  /// **'vérifiés'**
  String get checkedLabel;

  /// No description provided for @offlineDownloadUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Le téléchargement hors ligne sera disponible après configuration d\'une source cartographique autorisée.'**
  String get offlineDownloadUnavailable;

  /// No description provided for @missionAlreadyDone.
  ///
  /// In fr, this message translates to:
  /// **'Cette mission est terminée. Elle est disponible uniquement en consultation.'**
  String get missionAlreadyDone;

  /// No description provided for @aiVision.
  ///
  /// In fr, this message translates to:
  /// **'Vision IA'**
  String get aiVision;

  /// No description provided for @offlineBadge.
  ///
  /// In fr, this message translates to:
  /// **'Hors-ligne'**
  String get offlineBadge;

  /// No description provided for @anomaliesFound.
  ///
  /// In fr, this message translates to:
  /// **'Anomalies relevées'**
  String get anomaliesFound;

  /// No description provided for @aiHint.
  ///
  /// In fr, this message translates to:
  /// **'Détectées par l\'IA, validées par l\'agent'**
  String get aiHint;

  /// No description provided for @vehicleLabel.
  ///
  /// In fr, this message translates to:
  /// **'VÉHICULE'**
  String get vehicleLabel;

  /// No description provided for @limitLabel.
  ///
  /// In fr, this message translates to:
  /// **'LIMITE'**
  String get limitLabel;

  /// No description provided for @noActiveMission.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez et préparez une mission dans l\'onglet Missions.'**
  String get noActiveMission;

  /// No description provided for @surveyRecoveryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Collecte interrompue'**
  String get surveyRecoveryTitle;

  /// No description provided for @resumeSurveyLabel.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre la collecte'**
  String get resumeSurveyLabel;

  /// No description provided for @closeSurveyLabel.
  ///
  /// In fr, this message translates to:
  /// **'Clôturer la collecte'**
  String get closeSurveyLabel;

  /// No description provided for @multipleOpenSurveysMessage.
  ///
  /// In fr, this message translates to:
  /// **'Plusieurs collectes sont restées ouvertes. Clôturez-les individuellement avant de reprendre.'**
  String get multipleOpenSurveysMessage;

  /// No description provided for @surveyResumeUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Cette collecte n\'est plus disponible pour reprise.'**
  String get surveyResumeUnavailable;

  /// No description provided for @surveyAlreadyActive.
  ///
  /// In fr, this message translates to:
  /// **'Une collecte est déjà active ou en cours de démarrage.'**
  String get surveyAlreadyActive;

  /// No description provided for @confirmBtn.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get confirmBtn;

  /// No description provided for @rejectBtn.
  ///
  /// In fr, this message translates to:
  /// **'Rejeter'**
  String get rejectBtn;

  /// No description provided for @radarLabel.
  ///
  /// In fr, this message translates to:
  /// **'Radar'**
  String get radarLabel;

  /// No description provided for @vehiclesWord.
  ///
  /// In fr, this message translates to:
  /// **'véhicules'**
  String get vehiclesWord;

  /// No description provided for @locationDenied.
  ///
  /// In fr, this message translates to:
  /// **'Autorisation de localisation refusée.'**
  String get locationDenied;

  /// No description provided for @cameraError.
  ///
  /// In fr, this message translates to:
  /// **'Caméra indisponible'**
  String get cameraError;

  /// No description provided for @videoSaved.
  ///
  /// In fr, this message translates to:
  /// **'Vidéo enregistrée sur le téléphone'**
  String get videoSaved;

  /// No description provided for @anomalyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Fiche anomalie'**
  String get anomalyTitle;

  /// No description provided for @savedOfflineHint.
  ///
  /// In fr, this message translates to:
  /// **'enregistré hors-ligne'**
  String get savedOfflineHint;

  /// No description provided for @typeLabel.
  ///
  /// In fr, this message translates to:
  /// **'TYPE D\'ANOMALIE'**
  String get typeLabel;

  /// No description provided for @sideLabel.
  ///
  /// In fr, this message translates to:
  /// **'CÔTÉ DE LA ROUTE'**
  String get sideLabel;

  /// No description provided for @sideRight.
  ///
  /// In fr, this message translates to:
  /// **'Droit'**
  String get sideRight;

  /// No description provided for @sideLeft.
  ///
  /// In fr, this message translates to:
  /// **'Gauche'**
  String get sideLeft;

  /// No description provided for @sideMedian.
  ///
  /// In fr, this message translates to:
  /// **'Terre-plein'**
  String get sideMedian;

  /// No description provided for @severityLabel.
  ///
  /// In fr, this message translates to:
  /// **'GRAVITÉ ESTIMÉE'**
  String get severityLabel;

  /// No description provided for @sevLow.
  ///
  /// In fr, this message translates to:
  /// **'Faible'**
  String get sevLow;

  /// No description provided for @sevMedium.
  ///
  /// In fr, this message translates to:
  /// **'Moyenne'**
  String get sevMedium;

  /// No description provided for @sevHigh.
  ///
  /// In fr, this message translates to:
  /// **'Élevée'**
  String get sevHigh;

  /// No description provided for @commentLabel.
  ///
  /// In fr, this message translates to:
  /// **'COMMENTAIRE'**
  String get commentLabel;

  /// No description provided for @addPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter une photo'**
  String get addPhoto;

  /// No description provided for @saveAnomaly.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer l\'anomalie'**
  String get saveAnomaly;

  /// No description provided for @saveAnomalyFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'enregistrer l\'anomalie. Vérifiez les données locales et réessayez.'**
  String get saveAnomalyFailed;

  /// No description provided for @photoSaveFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'enregistrer la photo. Vérifiez l\'espace disponible et réessayez.'**
  String get photoSaveFailed;

  /// No description provided for @photoCleanupFailed.
  ///
  /// In fr, this message translates to:
  /// **'L\'enregistrement a échoué et certains fichiers temporaires n\'ont pas pu être nettoyés.'**
  String get photoCleanupFailed;

  /// No description provided for @proofPhotoMissing.
  ///
  /// In fr, this message translates to:
  /// **'Le fichier de la photo après travaux est introuvable. La preuve ne peut pas être préparée.'**
  String get proofPhotoMissing;

  /// No description provided for @proofSaveFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de préparer ou modifier la preuve. Les données locales sont conservées; réessayez.'**
  String get proofSaveFailed;

  /// No description provided for @photosWord.
  ///
  /// In fr, this message translates to:
  /// **'PHOTOS'**
  String get photosWord;

  /// No description provided for @speedsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mesures de vitesse'**
  String get speedsTitle;

  /// No description provided for @speedsSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Avec la garde nationale · cinémomètre'**
  String get speedsSubtitle;

  /// No description provided for @v85Caption.
  ///
  /// In fr, this message translates to:
  /// **'V85 · vitesse sous laquelle roulent 85 % des véhicules'**
  String get v85Caption;

  /// No description provided for @meanLabel.
  ///
  /// In fr, this message translates to:
  /// **'moyenne'**
  String get meanLabel;

  /// No description provided for @maxLabel.
  ///
  /// In fr, this message translates to:
  /// **'maximum'**
  String get maxLabel;

  /// No description provided for @distributionTitle.
  ///
  /// In fr, this message translates to:
  /// **'RÉPARTITION DES VITESSES (KM/H)'**
  String get distributionTitle;

  /// No description provided for @newMeasure.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle mesure (km/h)'**
  String get newMeasure;

  /// No description provided for @addBtn.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get addBtn;

  /// No description provided for @attachBtn.
  ///
  /// In fr, this message translates to:
  /// **'Valider et rattacher au segment'**
  String get attachBtn;

  /// No description provided for @invalidSpeed.
  ///
  /// In fr, this message translates to:
  /// **'Vitesse invalide (5 à 200 km/h)'**
  String get invalidSpeed;

  /// No description provided for @radarNewLotHint.
  ///
  /// In fr, this message translates to:
  /// **'La prochaine mesure ouvrira un nouveau lot radar.'**
  String get radarNewLotHint;

  /// No description provided for @radarMultipleOpenLots.
  ///
  /// In fr, this message translates to:
  /// **'Plusieurs lots radar sont ouverts pour cette mission. Aucune saisie ni clôture n\'est possible avant résolution.'**
  String get radarMultipleOpenLots;

  /// No description provided for @radarLotInconsistent.
  ///
  /// In fr, this message translates to:
  /// **'Les lots radar contiennent des associations incohérentes. Vérifiez les données locales avant de continuer.'**
  String get radarLotInconsistent;

  /// No description provided for @radarSaveFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'enregistrer la mesure radar. Les données existantes sont conservées; réessayez.'**
  String get radarSaveFailed;

  /// No description provided for @radarCloseFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de clôturer ce lot radar. Réessayez.'**
  String get radarCloseFailed;

  /// No description provided for @radarGpsUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Position non associée : fix absent, âgé de plus de 30 s ou précision supérieure à 20 m. PK et coordonnées laissés vides.'**
  String get radarGpsUnavailable;

  /// No description provided for @radarApproximatePk.
  ///
  /// In fr, this message translates to:
  /// **'PK estimé par projection en ligne droite (non précis)'**
  String get radarApproximatePk;

  /// No description provided for @radarLoadFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger les lots radar. Vérifiez la base locale avant de continuer.'**
  String get radarLoadFailed;

  /// No description provided for @radarAppTimestampHint.
  ///
  /// In fr, this message translates to:
  /// **'L\'heure est celle de la saisie dans l\'application, pas une heure fournie par le radar.'**
  String get radarAppTimestampHint;

  /// No description provided for @syncTitle.
  ///
  /// In fr, this message translates to:
  /// **'Synchronisation'**
  String get syncTitle;

  /// No description provided for @syncSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Envoi des relevés vers le serveur ONSR'**
  String get syncSubtitle;

  /// No description provided for @pendingWord.
  ///
  /// In fr, this message translates to:
  /// **'en attente'**
  String get pendingWord;

  /// No description provided for @onlineBadge.
  ///
  /// In fr, this message translates to:
  /// **'En ligne'**
  String get onlineBadge;

  /// No description provided for @toSendLabel.
  ///
  /// In fr, this message translates to:
  /// **'à envoyer'**
  String get toSendLabel;

  /// No description provided for @connLost.
  ///
  /// In fr, this message translates to:
  /// **'Connexion perdue'**
  String get connLost;

  /// No description provided for @connLostMsg.
  ///
  /// In fr, this message translates to:
  /// **'Les éléments non envoyés restent dans le téléphone : rien n\'est perdu. Réessayez dès que le réseau revient.'**
  String get connLostMsg;

  /// No description provided for @syncFailed.
  ///
  /// In fr, this message translates to:
  /// **'La synchronisation locale a échoué. Les éléments non envoyés restent dans la file.'**
  String get syncFailed;

  /// No description provided for @queueTitle.
  ///
  /// In fr, this message translates to:
  /// **'FILE D\'ENVOI'**
  String get queueTitle;

  /// No description provided for @sentLabel.
  ///
  /// In fr, this message translates to:
  /// **'Envoyé'**
  String get sentLabel;

  /// No description provided for @retryBtn.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get retryBtn;

  /// No description provided for @syncBtn.
  ///
  /// In fr, this message translates to:
  /// **'Synchroniser'**
  String get syncBtn;

  /// No description provided for @nothingToSend.
  ///
  /// In fr, this message translates to:
  /// **'Rien à envoyer'**
  String get nothingToSend;

  /// No description provided for @lastSyncLabel.
  ///
  /// In fr, this message translates to:
  /// **'Dernière synchro'**
  String get lastSyncLabel;

  /// No description provided for @kindVideo.
  ///
  /// In fr, this message translates to:
  /// **'Vidéos géolocalisées'**
  String get kindVideo;

  /// No description provided for @kindAnomalies.
  ///
  /// In fr, this message translates to:
  /// **'Anomalies et photos'**
  String get kindAnomalies;

  /// No description provided for @kindRadar.
  ///
  /// In fr, this message translates to:
  /// **'Mesures radar'**
  String get kindRadar;

  /// No description provided for @kindTrack.
  ///
  /// In fr, this message translates to:
  /// **'Trace GPS et détections'**
  String get kindTrack;

  /// No description provided for @kindProof.
  ///
  /// In fr, this message translates to:
  /// **'Preuve de travaux'**
  String get kindProof;

  /// No description provided for @worksTitle.
  ///
  /// In fr, this message translates to:
  /// **'Travaux'**
  String get worksTitle;

  /// No description provided for @proofTitle.
  ///
  /// In fr, this message translates to:
  /// **'Preuve de travaux'**
  String get proofTitle;

  /// No description provided for @proofRequestedBy.
  ///
  /// In fr, this message translates to:
  /// **'Demandée par le gouverneur · suivi M6'**
  String get proofRequestedBy;

  /// No description provided for @toVerifyBadge.
  ///
  /// In fr, this message translates to:
  /// **'À vérifier'**
  String get toVerifyBadge;

  /// No description provided for @readyBadge.
  ///
  /// In fr, this message translates to:
  /// **'Prête à envoyer'**
  String get readyBadge;

  /// No description provided for @sentBadge.
  ///
  /// In fr, this message translates to:
  /// **'Envoyée'**
  String get sentBadge;

  /// No description provided for @beforeCaption.
  ///
  /// In fr, this message translates to:
  /// **'AVANT · 2022'**
  String get beforeCaption;

  /// No description provided for @afterCaption.
  ///
  /// In fr, this message translates to:
  /// **'APRÈS · photo du jour'**
  String get afterCaption;

  /// No description provided for @conformityLabel.
  ///
  /// In fr, this message translates to:
  /// **'CONFORMITÉ'**
  String get conformityLabel;

  /// No description provided for @wPlateau.
  ///
  /// In fr, this message translates to:
  /// **'Hauteur du plateau conforme'**
  String get wPlateau;

  /// No description provided for @wMarquage.
  ///
  /// In fr, this message translates to:
  /// **'Marquage blanc visible'**
  String get wMarquage;

  /// No description provided for @wPanneaux.
  ///
  /// In fr, this message translates to:
  /// **'Panneaux en place'**
  String get wPanneaux;

  /// No description provided for @wEclairage.
  ///
  /// In fr, this message translates to:
  /// **'Éclairage du passage'**
  String get wEclairage;

  /// No description provided for @takePhoto.
  ///
  /// In fr, this message translates to:
  /// **'Prendre la photo'**
  String get takePhoto;

  /// No description provided for @sendProof.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer la preuve'**
  String get sendProof;

  /// No description provided for @noProofs.
  ///
  /// In fr, this message translates to:
  /// **'Aucune preuve demandée.'**
  String get noProofs;

  /// No description provided for @refreshProofRequests.
  ///
  /// In fr, this message translates to:
  /// **'Actualiser les demandes de preuve'**
  String get refreshProofRequests;

  /// No description provided for @proofRequestRefreshFailed.
  ///
  /// In fr, this message translates to:
  /// **'Impossible d\'actualiser les demandes. Les données locales sont conservées.'**
  String get proofRequestRefreshFailed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
