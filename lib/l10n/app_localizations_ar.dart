// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'KidLearn';

  @override
  String get welcome => 'مرحباً';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get register => 'إنشاء حساب';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get logoutConfirm => 'هل تريد تسجيل الخروج فعلاً؟';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'تأكيد';

  @override
  String get save => 'حفظ';

  @override
  String get saving => 'جارٍ الحفظ...';

  @override
  String get edit => 'تعديل';

  @override
  String get delete => 'حذف';

  @override
  String get back => 'رجوع';

  @override
  String get home => 'الرئيسية';

  @override
  String get scanner => 'الماسح';

  @override
  String get translation => 'الترجمة';

  @override
  String get history => 'السجل';

  @override
  String get settings => 'الإعدادات';

  @override
  String get profile => 'ملفي الشخصي';

  @override
  String welcomeUser(String name) {
    return 'مرحباً $name! 🚀';
  }

  @override
  String get coursesCompleted => '3 دروس مكتملة هذا الأسبوع';

  @override
  String get percentCompleted => '65% مكتمل';

  @override
  String get popularCourses => 'الدروس الشائعة';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get features => 'المميزات';

  @override
  String get scanTitle => 'مسح كائن';

  @override
  String get scanSubtitle => 'وجّه الكاميرا نحو كائن للتعرف عليه';

  @override
  String get startScan => 'بدء المسح';

  @override
  String get scanning => 'جارٍ المسح...';

  @override
  String get lastScans => 'آخر عمليات المسح';

  @override
  String get chooseImage => 'اختر صورة';

  @override
  String get tapToChoose => 'اضغط لاختيار\nصورة 📸';

  @override
  String get cameraOrGallery => 'الكاميرا أو المعرض';

  @override
  String get camera => 'الكاميرا';

  @override
  String get gallery => 'المعرض';

  @override
  String get analyzeImage => 'تحليل الصورة 🔍';

  @override
  String get analyzing => 'جارٍ التحليل...';

  @override
  String get noObjectDetected => 'لم يتم اكتشاف أي كائن. جرب صورة أخرى!';

  @override
  String get objectsDetected => 'الكائنات المكتشفة';

  @override
  String get analysisError => 'خطأ في التحليل';

  @override
  String get translateTitle => 'الترجمة 🌍';

  @override
  String get translateHint => 'مثال: cat, dog, house, bonjour...';

  @override
  String get translateBtn => 'ترجمة 🌍';

  @override
  String get translating => 'جارٍ الترجمة...';

  @override
  String get downloadingModels => 'جارٍ تحميل نماذج اللغة...';

  @override
  String get translationDone => 'اكتملت الترجمة ✅';

  @override
  String get copyAll => 'نسخ الكل';

  @override
  String get copied => 'تم نسخ النص!';

  @override
  String get historyTitle => 'السجل';

  @override
  String get noHistory => 'لا يوجد سجل';

  @override
  String get all => 'الكل';

  @override
  String get scans => 'المسح';

  @override
  String get translations => 'الترجمات';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get preferences => 'التفضيلات';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get darkModeSubtitle => 'المظهر الداكن للتطبيق';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get notificationsSubtitle => 'تلقي تنبيهات التعلم';

  @override
  String get sounds => 'الأصوات';

  @override
  String get soundsSubtitle => 'المؤثرات الصوتية والنطق';

  @override
  String get vibration => 'الاهتزاز';

  @override
  String get vibrationSubtitle => 'التغذية الراجعة اللمسية';

  @override
  String get language => 'اللغة';

  @override
  String get account => 'الحساب';

  @override
  String get editProfile => 'تعديل الملف الشخصي';

  @override
  String get editProfileSubtitle => 'الاسم، الصورة، المعلومات';

  @override
  String get changePassword => 'تغيير كلمة المرور';

  @override
  String get changePasswordSubtitle => 'أمان الحساب';

  @override
  String get about => 'حول التطبيق';

  @override
  String get appVersion => 'إصدار التطبيق';

  @override
  String get helpSupport => 'المساعدة والدعم';

  @override
  String get helpSupportSubtitle => 'مركز مساعدة KidLearn';

  @override
  String get activeAccount => 'حساب نشط';

  @override
  String get profileTitle => 'ملفي الشخصي';

  @override
  String get changePhoto => 'اضغط لتغيير الصورة';

  @override
  String get firstName => 'الاسم الأول';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get verified => 'موثق ✓';

  @override
  String get security => 'الأمان';

  @override
  String get resetPassword => 'تغيير كلمة المرور';

  @override
  String get resetPasswordSubtitle => 'استقبال بريد إعادة التعيين';

  @override
  String get disconnect => 'تسجيل الخروج';

  @override
  String get disconnectSubtitle => 'مغادرة حساب KidLearn';

  @override
  String get dangerZone => 'منطقة الخطر';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get deleteAccountSubtitle => 'إجراء لا رجعة فيه';

  @override
  String get deleteAccountConfirm =>
      'هذا الإجراء لا رجعة فيه.\nسيتم حذف حسابك نهائياً.';

  @override
  String get profileUpdated => 'تم تحديث الملف الشخصي! ✅';

  @override
  String get photoUpdated => 'تم تحديث صورة الملف الشخصي! 📸';

  @override
  String get photoDeleted => 'تم حذف الصورة!';

  @override
  String get emailSent => 'تم إرسال بريد إعادة التعيين! 📧';

  @override
  String get errorUpdate => 'خطأ في التحديث!';

  @override
  String get errorEmpty => 'لا يمكن أن يكون الاسم الأول فارغاً!';
}
