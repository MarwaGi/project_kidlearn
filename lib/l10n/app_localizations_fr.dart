// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'KidLearn';

  @override
  String get welcome => 'Bienvenue';

  @override
  String get login => 'Se connecter';

  @override
  String get register => 'S\'inscrire';

  @override
  String get logout => 'Déconnexion';

  @override
  String get logoutConfirm => 'Tu veux vraiment te déconnecter ?';

  @override
  String get cancel => 'Annuler';

  @override
  String get confirm => 'Confirmer';

  @override
  String get save => 'Sauvegarder';

  @override
  String get saving => 'Sauvegarde...';

  @override
  String get edit => 'Modifier';

  @override
  String get delete => 'Supprimer';

  @override
  String get back => 'Retour';

  @override
  String get home => 'Accueil';

  @override
  String get scanner => 'Scanner';

  @override
  String get translation => 'Traduction';

  @override
  String get history => 'Historique';

  @override
  String get settings => 'Paramètres';

  @override
  String get profile => 'Mon Profil';

  @override
  String welcomeUser(String name) {
    return 'Bienvenue $name ! 🚀';
  }

  @override
  String get coursesCompleted => '3 cours complétés cette semaine';

  @override
  String get percentCompleted => '65% complété';

  @override
  String get popularCourses => 'Cours populaires';

  @override
  String get seeAll => 'Voir tout';

  @override
  String get features => 'Fonctionnalités';

  @override
  String get scanTitle => 'Scanner un objet';

  @override
  String get scanSubtitle =>
      'Pointe la caméra vers un objet pour l\'identifier';

  @override
  String get startScan => 'Lancer le scan';

  @override
  String get scanning => 'Scanning...';

  @override
  String get lastScans => 'Derniers scans';

  @override
  String get chooseImage => 'Choisir une image';

  @override
  String get tapToChoose => 'Appuie pour choisir\nune image 📸';

  @override
  String get cameraOrGallery => 'Caméra ou galerie';

  @override
  String get camera => 'Caméra';

  @override
  String get gallery => 'Galerie';

  @override
  String get analyzeImage => 'Analyser l\'image 🔍';

  @override
  String get analyzing => 'Analyse en cours...';

  @override
  String get noObjectDetected =>
      'Aucun objet détecté. Essaie avec une autre image !';

  @override
  String get objectsDetected => 'Objets détectés';

  @override
  String get analysisError => 'Erreur lors de l\'analyse';

  @override
  String get translateTitle => 'Traduction 🌍';

  @override
  String get translateHint => 'Ex: cat, dog, house, bonjour...';

  @override
  String get translateBtn => 'Traduire 🌍';

  @override
  String get translating => 'Traduction en cours...';

  @override
  String get downloadingModels => 'Téléchargement des modèles de langue...';

  @override
  String get translationDone => 'Traduction terminée ✅';

  @override
  String get copyAll => 'Tout copier';

  @override
  String get copied => 'Texte copié !';

  @override
  String get historyTitle => 'Historique';

  @override
  String get noHistory => 'Aucun historique';

  @override
  String get all => 'Tout';

  @override
  String get scans => 'Scans';

  @override
  String get translations => 'Traductions';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get preferences => 'Préférences';

  @override
  String get darkMode => 'Mode sombre';

  @override
  String get darkModeSubtitle => 'Thème foncé de l\'application';

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationsSubtitle => 'Recevoir des alertes d\'apprentissage';

  @override
  String get sounds => 'Sons';

  @override
  String get soundsSubtitle => 'Effets sonores et prononciation';

  @override
  String get vibration => 'Vibration';

  @override
  String get vibrationSubtitle => 'Retour haptique';

  @override
  String get language => 'Langue';

  @override
  String get account => 'Compte';

  @override
  String get editProfile => 'Modifier le profil';

  @override
  String get editProfileSubtitle => 'Nom, photo, informations';

  @override
  String get changePassword => 'Changer le mot de passe';

  @override
  String get changePasswordSubtitle => 'Sécurité du compte';

  @override
  String get about => 'À propos';

  @override
  String get appVersion => 'Version de l\'app';

  @override
  String get helpSupport => 'Aide & Support';

  @override
  String get helpSupportSubtitle => 'Centre d\'aide KidLearn';

  @override
  String get activeAccount => 'Compte actif';

  @override
  String get profileTitle => 'Mon Profil';

  @override
  String get changePhoto => 'Appuie pour changer la photo';

  @override
  String get firstName => 'Prénom';

  @override
  String get email => 'Email';

  @override
  String get verified => 'Vérifié ✓';

  @override
  String get security => 'Sécurité';

  @override
  String get resetPassword => 'Changer le mot de passe';

  @override
  String get resetPasswordSubtitle => 'Recevoir un email de réinitialisation';

  @override
  String get disconnect => 'Se déconnecter';

  @override
  String get disconnectSubtitle => 'Quitter ton compte KidLearn';

  @override
  String get dangerZone => 'Zone de danger';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get deleteAccountSubtitle => 'Action irréversible';

  @override
  String get deleteAccountConfirm =>
      'Cette action est irréversible.\nTon compte sera définitivement supprimé.';

  @override
  String get profileUpdated => 'Profil mis à jour ! ✅';

  @override
  String get photoUpdated => 'Photo de profil mise à jour ! 📸';

  @override
  String get photoDeleted => 'Photo supprimée !';

  @override
  String get emailSent => 'Email de réinitialisation envoyé ! 📧';

  @override
  String get errorUpdate => 'Erreur lors de la mise à jour !';

  @override
  String get errorEmpty => 'Le prénom ne peut pas être vide !';
}
