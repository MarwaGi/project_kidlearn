import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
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
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In fr, this message translates to:
  /// **'KidLearn'**
  String get appTitle;

  /// No description provided for @welcome.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue'**
  String get welcome;

  /// No description provided for @login.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter'**
  String get login;

  /// No description provided for @register.
  ///
  /// In fr, this message translates to:
  /// **'S\'inscrire'**
  String get register;

  /// No description provided for @logout.
  ///
  /// In fr, this message translates to:
  /// **'Déconnexion'**
  String get logout;

  /// No description provided for @logoutConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Tu veux vraiment te déconnecter ?'**
  String get logoutConfirm;

  /// No description provided for @cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get confirm;

  /// No description provided for @save.
  ///
  /// In fr, this message translates to:
  /// **'Sauvegarder'**
  String get save;

  /// No description provided for @saving.
  ///
  /// In fr, this message translates to:
  /// **'Sauvegarde...'**
  String get saving;

  /// No description provided for @edit.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get delete;

  /// No description provided for @back.
  ///
  /// In fr, this message translates to:
  /// **'Retour'**
  String get back;

  /// No description provided for @home.
  ///
  /// In fr, this message translates to:
  /// **'Accueil'**
  String get home;

  /// No description provided for @scanner.
  ///
  /// In fr, this message translates to:
  /// **'Scanner'**
  String get scanner;

  /// No description provided for @translation.
  ///
  /// In fr, this message translates to:
  /// **'Traduction'**
  String get translation;

  /// No description provided for @history.
  ///
  /// In fr, this message translates to:
  /// **'Historique'**
  String get history;

  /// No description provided for @settings.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get settings;

  /// No description provided for @profile.
  ///
  /// In fr, this message translates to:
  /// **'Mon Profil'**
  String get profile;

  /// No description provided for @welcomeUser.
  ///
  /// In fr, this message translates to:
  /// **'Bienvenue {name} ! 🚀'**
  String welcomeUser(String name);

  /// No description provided for @coursesCompleted.
  ///
  /// In fr, this message translates to:
  /// **'3 cours complétés cette semaine'**
  String get coursesCompleted;

  /// No description provided for @percentCompleted.
  ///
  /// In fr, this message translates to:
  /// **'65% complété'**
  String get percentCompleted;

  /// No description provided for @popularCourses.
  ///
  /// In fr, this message translates to:
  /// **'Cours populaires'**
  String get popularCourses;

  /// No description provided for @seeAll.
  ///
  /// In fr, this message translates to:
  /// **'Voir tout'**
  String get seeAll;

  /// No description provided for @features.
  ///
  /// In fr, this message translates to:
  /// **'Fonctionnalités'**
  String get features;

  /// No description provided for @scanTitle.
  ///
  /// In fr, this message translates to:
  /// **'Scanner un objet'**
  String get scanTitle;

  /// No description provided for @scanSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Pointe la caméra vers un objet pour l\'identifier'**
  String get scanSubtitle;

  /// No description provided for @startScan.
  ///
  /// In fr, this message translates to:
  /// **'Lancer le scan'**
  String get startScan;

  /// No description provided for @scanning.
  ///
  /// In fr, this message translates to:
  /// **'Scanning...'**
  String get scanning;

  /// No description provided for @lastScans.
  ///
  /// In fr, this message translates to:
  /// **'Derniers scans'**
  String get lastScans;

  /// No description provided for @chooseImage.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une image'**
  String get chooseImage;

  /// No description provided for @tapToChoose.
  ///
  /// In fr, this message translates to:
  /// **'Appuie pour choisir\nune image 📸'**
  String get tapToChoose;

  /// No description provided for @cameraOrGallery.
  ///
  /// In fr, this message translates to:
  /// **'Caméra ou galerie'**
  String get cameraOrGallery;

  /// No description provided for @camera.
  ///
  /// In fr, this message translates to:
  /// **'Caméra'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In fr, this message translates to:
  /// **'Galerie'**
  String get gallery;

  /// No description provided for @analyzeImage.
  ///
  /// In fr, this message translates to:
  /// **'Analyser l\'image 🔍'**
  String get analyzeImage;

  /// No description provided for @analyzing.
  ///
  /// In fr, this message translates to:
  /// **'Analyse en cours...'**
  String get analyzing;

  /// No description provided for @noObjectDetected.
  ///
  /// In fr, this message translates to:
  /// **'Aucun objet détecté. Essaie avec une autre image !'**
  String get noObjectDetected;

  /// No description provided for @objectsDetected.
  ///
  /// In fr, this message translates to:
  /// **'Objets détectés'**
  String get objectsDetected;

  /// No description provided for @analysisError.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de l\'analyse'**
  String get analysisError;

  /// No description provided for @translateTitle.
  ///
  /// In fr, this message translates to:
  /// **'Traduction 🌍'**
  String get translateTitle;

  /// No description provided for @translateHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex: cat, dog, house, bonjour...'**
  String get translateHint;

  /// No description provided for @translateBtn.
  ///
  /// In fr, this message translates to:
  /// **'Traduire 🌍'**
  String get translateBtn;

  /// No description provided for @translating.
  ///
  /// In fr, this message translates to:
  /// **'Traduction en cours...'**
  String get translating;

  /// No description provided for @downloadingModels.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargement des modèles de langue...'**
  String get downloadingModels;

  /// No description provided for @translationDone.
  ///
  /// In fr, this message translates to:
  /// **'Traduction terminée ✅'**
  String get translationDone;

  /// No description provided for @copyAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout copier'**
  String get copyAll;

  /// No description provided for @copied.
  ///
  /// In fr, this message translates to:
  /// **'Texte copié !'**
  String get copied;

  /// No description provided for @historyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Historique'**
  String get historyTitle;

  /// No description provided for @noHistory.
  ///
  /// In fr, this message translates to:
  /// **'Aucun historique'**
  String get noHistory;

  /// No description provided for @all.
  ///
  /// In fr, this message translates to:
  /// **'Tout'**
  String get all;

  /// No description provided for @scans.
  ///
  /// In fr, this message translates to:
  /// **'Scans'**
  String get scans;

  /// No description provided for @translations.
  ///
  /// In fr, this message translates to:
  /// **'Traductions'**
  String get translations;

  /// No description provided for @settingsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Paramètres'**
  String get settingsTitle;

  /// No description provided for @preferences.
  ///
  /// In fr, this message translates to:
  /// **'Préférences'**
  String get preferences;

  /// No description provided for @darkMode.
  ///
  /// In fr, this message translates to:
  /// **'Mode sombre'**
  String get darkMode;

  /// No description provided for @darkModeSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Thème foncé de l\'application'**
  String get darkModeSubtitle;

  /// No description provided for @notifications.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notificationsSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Recevoir des alertes d\'apprentissage'**
  String get notificationsSubtitle;

  /// No description provided for @sounds.
  ///
  /// In fr, this message translates to:
  /// **'Sons'**
  String get sounds;

  /// No description provided for @soundsSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Effets sonores et prononciation'**
  String get soundsSubtitle;

  /// No description provided for @vibration.
  ///
  /// In fr, this message translates to:
  /// **'Vibration'**
  String get vibration;

  /// No description provided for @vibrationSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Retour haptique'**
  String get vibrationSubtitle;

  /// No description provided for @language.
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get language;

  /// No description provided for @account.
  ///
  /// In fr, this message translates to:
  /// **'Compte'**
  String get account;

  /// No description provided for @editProfile.
  ///
  /// In fr, this message translates to:
  /// **'Modifier le profil'**
  String get editProfile;

  /// No description provided for @editProfileSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Nom, photo, informations'**
  String get editProfileSubtitle;

  /// No description provided for @changePassword.
  ///
  /// In fr, this message translates to:
  /// **'Changer le mot de passe'**
  String get changePassword;

  /// No description provided for @changePasswordSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Sécurité du compte'**
  String get changePasswordSubtitle;

  /// No description provided for @about.
  ///
  /// In fr, this message translates to:
  /// **'À propos'**
  String get about;

  /// No description provided for @appVersion.
  ///
  /// In fr, this message translates to:
  /// **'Version de l\'app'**
  String get appVersion;

  /// No description provided for @helpSupport.
  ///
  /// In fr, this message translates to:
  /// **'Aide & Support'**
  String get helpSupport;

  /// No description provided for @helpSupportSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Centre d\'aide KidLearn'**
  String get helpSupportSubtitle;

  /// No description provided for @activeAccount.
  ///
  /// In fr, this message translates to:
  /// **'Compte actif'**
  String get activeAccount;

  /// No description provided for @profileTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mon Profil'**
  String get profileTitle;

  /// No description provided for @changePhoto.
  ///
  /// In fr, this message translates to:
  /// **'Appuie pour changer la photo'**
  String get changePhoto;

  /// No description provided for @firstName.
  ///
  /// In fr, this message translates to:
  /// **'Prénom'**
  String get firstName;

  /// No description provided for @email.
  ///
  /// In fr, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @verified.
  ///
  /// In fr, this message translates to:
  /// **'Vérifié ✓'**
  String get verified;

  /// No description provided for @security.
  ///
  /// In fr, this message translates to:
  /// **'Sécurité'**
  String get security;

  /// No description provided for @resetPassword.
  ///
  /// In fr, this message translates to:
  /// **'Changer le mot de passe'**
  String get resetPassword;

  /// No description provided for @resetPasswordSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Recevoir un email de réinitialisation'**
  String get resetPasswordSubtitle;

  /// No description provided for @disconnect.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get disconnect;

  /// No description provided for @disconnectSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Quitter ton compte KidLearn'**
  String get disconnectSubtitle;

  /// No description provided for @dangerZone.
  ///
  /// In fr, this message translates to:
  /// **'Zone de danger'**
  String get dangerZone;

  /// No description provided for @deleteAccount.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer le compte'**
  String get deleteAccount;

  /// No description provided for @deleteAccountSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Action irréversible'**
  String get deleteAccountSubtitle;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Cette action est irréversible.\nTon compte sera définitivement supprimé.'**
  String get deleteAccountConfirm;

  /// No description provided for @profileUpdated.
  ///
  /// In fr, this message translates to:
  /// **'Profil mis à jour ! ✅'**
  String get profileUpdated;

  /// No description provided for @photoUpdated.
  ///
  /// In fr, this message translates to:
  /// **'Photo de profil mise à jour ! 📸'**
  String get photoUpdated;

  /// No description provided for @photoDeleted.
  ///
  /// In fr, this message translates to:
  /// **'Photo supprimée !'**
  String get photoDeleted;

  /// No description provided for @emailSent.
  ///
  /// In fr, this message translates to:
  /// **'Email de réinitialisation envoyé ! 📧'**
  String get emailSent;

  /// No description provided for @errorUpdate.
  ///
  /// In fr, this message translates to:
  /// **'Erreur lors de la mise à jour !'**
  String get errorUpdate;

  /// No description provided for @errorEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Le prénom ne peut pas être vide !'**
  String get errorEmpty;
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
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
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
