// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'KidLearn';

  @override
  String get welcome => 'Welcome';

  @override
  String get login => 'Login';

  @override
  String get register => 'Sign Up';

  @override
  String get logout => 'Logout';

  @override
  String get logoutConfirm => 'Do you really want to logout?';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get save => 'Save';

  @override
  String get saving => 'Saving...';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get back => 'Back';

  @override
  String get home => 'Home';

  @override
  String get scanner => 'Scanner';

  @override
  String get translation => 'Translation';

  @override
  String get history => 'History';

  @override
  String get settings => 'Settings';

  @override
  String get profile => 'My Profile';

  @override
  String welcomeUser(String name) {
    return 'Hello $name! 🚀';
  }

  @override
  String get coursesCompleted => '3 courses completed this week';

  @override
  String get percentCompleted => '65% completed';

  @override
  String get popularCourses => 'Popular Courses';

  @override
  String get seeAll => 'See all';

  @override
  String get features => 'Features';

  @override
  String get scanTitle => 'Scan an object';

  @override
  String get scanSubtitle => 'Point the camera at an object to identify it';

  @override
  String get startScan => 'Start scan';

  @override
  String get scanning => 'Scanning...';

  @override
  String get lastScans => 'Last scans';

  @override
  String get chooseImage => 'Choose an image';

  @override
  String get tapToChoose => 'Tap to choose\nan image 📸';

  @override
  String get cameraOrGallery => 'Camera or gallery';

  @override
  String get camera => 'Camera';

  @override
  String get gallery => 'Gallery';

  @override
  String get analyzeImage => 'Analyze image 🔍';

  @override
  String get analyzing => 'Analyzing...';

  @override
  String get noObjectDetected => 'No object detected. Try another image!';

  @override
  String get objectsDetected => 'Objects detected';

  @override
  String get analysisError => 'Analysis error';

  @override
  String get translateTitle => 'Translation 🌍';

  @override
  String get translateHint => 'Ex: cat, dog, house, bonjour...';

  @override
  String get translateBtn => 'Translate 🌍';

  @override
  String get translating => 'Translating...';

  @override
  String get downloadingModels => 'Downloading language models...';

  @override
  String get translationDone => 'Translation done ✅';

  @override
  String get copyAll => 'Copy all';

  @override
  String get copied => 'Text copied!';

  @override
  String get historyTitle => 'History';

  @override
  String get noHistory => 'No history';

  @override
  String get all => 'All';

  @override
  String get scans => 'Scans';

  @override
  String get translations => 'Translations';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get preferences => 'Preferences';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get darkModeSubtitle => 'Dark theme of the application';

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationsSubtitle => 'Receive learning alerts';

  @override
  String get sounds => 'Sounds';

  @override
  String get soundsSubtitle => 'Sound effects and pronunciation';

  @override
  String get vibration => 'Vibration';

  @override
  String get vibrationSubtitle => 'Haptic feedback';

  @override
  String get language => 'Language';

  @override
  String get account => 'Account';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get editProfileSubtitle => 'Name, photo, information';

  @override
  String get changePassword => 'Change password';

  @override
  String get changePasswordSubtitle => 'Account security';

  @override
  String get about => 'About';

  @override
  String get appVersion => 'App version';

  @override
  String get helpSupport => 'Help & Support';

  @override
  String get helpSupportSubtitle => 'KidLearn help center';

  @override
  String get activeAccount => 'Active account';

  @override
  String get profileTitle => 'My Profile';

  @override
  String get changePhoto => 'Tap to change photo';

  @override
  String get firstName => 'First name';

  @override
  String get email => 'Email';

  @override
  String get verified => 'Verified ✓';

  @override
  String get security => 'Security';

  @override
  String get resetPassword => 'Change password';

  @override
  String get resetPasswordSubtitle => 'Receive a reset email';

  @override
  String get disconnect => 'Logout';

  @override
  String get disconnectSubtitle => 'Leave your KidLearn account';

  @override
  String get dangerZone => 'Danger zone';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountSubtitle => 'Irreversible action';

  @override
  String get deleteAccountConfirm =>
      'This action is irreversible.\nYour account will be permanently deleted.';

  @override
  String get profileUpdated => 'Profile updated! ✅';

  @override
  String get photoUpdated => 'Profile photo updated! 📸';

  @override
  String get photoDeleted => 'Photo deleted!';

  @override
  String get emailSent => 'Reset email sent! 📧';

  @override
  String get errorUpdate => 'Error updating!';

  @override
  String get errorEmpty => 'First name cannot be empty!';
}
