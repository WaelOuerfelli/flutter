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
