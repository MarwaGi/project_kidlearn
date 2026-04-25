import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:permission_handler/permission_handler.dart';
import 'l10n/app_localizations.dart';

import 'theme/app_theme.dart';
import 'providers/theme_provider.dart';
import 'providers/language_provider.dart';
import 'pages/splash.page.dart';
import 'pages/login.page.dart';
import 'pages/register.page.dart';
import 'pages/home.page.dart';
import 'pages/scan.page.dart';
import 'pages/translate.page.dart';
import 'pages/history.page.dart';
import 'pages/settings.page.dart';
import 'pages/profile.page.dart';
import 'pages/result.page.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // ✅ Demander permission notifications Android 13+
  await Permission.notification.request();

  // ✅ Initialiser les notifications + créer le canal
  await NotificationService().initialize();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider    = Provider.of<ThemeProvider>(context);
    final languageProvider = Provider.of<LanguageProvider>(context);

    return MaterialApp(
      title: 'KidLearn',
      debugShowCheckedModeBanner: false,

      // ── Thème ───────────────────────────────────────────────────
      theme:     AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.isDark ? ThemeMode.dark : ThemeMode.light,

      // ── Localisation ────────────────────────────────────────────
      locale: languageProvider.locale,
      supportedLocales: const [
        Locale('fr'),
        Locale('en'),
        Locale('ar'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // ── Routes ──────────────────────────────────────────────────
      routes: {
        '/splash'   : (context) => const SplashPage(),
        '/login'    : (context) => const LoginPage(),
        '/register' : (context) => const RegisterPage(),
        '/home'     : (context) => const HomePage(),
        '/scan'     : (context) => const ScanPage(),
        '/translate': (context) => const TranslatePage(),
        '/history'  : (context) => const HistoryPage(),
        '/settings' : (context) => const SettingsPage(),
        '/profile'  : (context) => const ProfilePage(),
      },

      // ── Page initiale ───────────────────────────────────────────
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const SplashPage();
          }
          if (snapshot.hasData && snapshot.data != null) {
            return const HomePage();
          }
          return const SplashPage();
        },
      ),
    );
  }
}