import 'package:flutter/material.dart';

/// ── Palette fixe KidLearn ────────────────────────────────────────────────
class AppColors {
  AppColors._();

  // Couleurs principales
  static const Color primary      = Color(0xFF00BCD4);
  static const Color primaryDark  = Color(0xFF0097A7);
  static const Color primaryLight = Color(0xFFE0F7FA);

  // Couleurs d'accent
  static const Color yellow = Color(0xFFFFC107);
  static const Color coral  = Color(0xFFFF5252);
  static const Color green  = Color(0xFF4CAF50);
  static const Color purple = Color(0xFF7C4DFF);

  // Couleurs light mode
  static const Color white      = Colors.white;
  static const Color background = Color(0xFFF5F5F5);
  static const Color cardBg     = Colors.white;
  static const Color textDark   = Color(0xFF1A1A1A);
  static const Color textGrey   = Colors.grey;

  // Couleurs dark mode
  static const Color darkBg      = Color(0xFF121212);
  static const Color darkSurface = Color(0xFF1E1E1E);
  static const Color darkCard    = Color(0xFF2C2C2C);
  static const Color darkText    = Color(0xFFE0E0E0);
  static const Color darkTextSub = Color(0xFF9E9E9E);

  // Gradient principal (toujours teal)
  static const LinearGradient mainGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryDark],
  );
}

/// ── Helper dynamique — utilise Theme.of(context) ─────────────────────────
/// Usage dans une page :
///   final t = AppDynamic(context);
///   color: t.bg       // fond de page
///   color: t.card     // fond de carte
///   color: t.text     // texte principal
///   color: t.subText  // texte secondaire
///   color: t.divider  // séparateur
class AppDynamic {
  final BuildContext context;
  const AppDynamic(this.context);

  bool get isDark =>
      Theme.of(context).brightness == Brightness.dark;

  // ── Fonds ──────────────────────────────────────────────────────────────
  Color get bg =>
      isDark ? AppColors.darkBg : AppColors.background;

  Color get surface =>
      isDark ? AppColors.darkSurface : Colors.white;

  Color get card =>
      isDark ? AppColors.darkCard : Colors.white;

  // ── Textes ─────────────────────────────────────────────────────────────
  Color get text =>
      isDark ? AppColors.darkText : AppColors.textDark;

  Color get subText =>
      isDark ? AppColors.darkTextSub : Colors.grey;

  // ── Bordures / séparateurs ─────────────────────────────────────────────
  Color get divider =>
      isDark ? const Color(0xFF3A3A3A) : const Color(0xFFE8E8E8);

  Color get border =>
      isDark ? const Color(0xFF3A3A3A) : Colors.grey.shade300;

  // ── Ombre ─────────────────────────────────────────────────────────────
  Color get shadow =>
      isDark ? Colors.black.withOpacity(0.3) : Colors.black.withOpacity(0.07);

  // ── Icônes ────────────────────────────────────────────────────────────
  Color get icon =>
      isDark ? AppColors.darkTextSub : Colors.grey;

  // ── Champs de saisie ──────────────────────────────────────────────────
  Color get fieldBg =>
      isDark ? AppColors.darkCard : const Color(0xFFF5F5F5);

  Color get fieldHint =>
      isDark ? AppColors.darkTextSub : Colors.grey.shade400;

  // ── Overlay sur gradient ──────────────────────────────────────────────
  Color get overlayWhite =>
      isDark
          ? Colors.white.withOpacity(0.05)
          : Colors.white.withOpacity(0.15);
}

/// ── Thèmes Flutter ────────────────────────────────────────────────────────
class AppTheme {
  AppTheme._();

  // ── Thème clair ───────────────────────────────────────────────────────
  static ThemeData get lightTheme => ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.white,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(fontSize: 18,
          fontWeight: FontWeight.w700, color: AppColors.white),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(
            fontSize: 16, fontWeight: FontWeight.w700),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),
      prefixIconColor: AppColors.primary,
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE0E0E0))),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE0E0E0))),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
              color: AppColors.primary, width: 2)),
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    ),

    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.coral,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12)),
      contentTextStyle: const TextStyle(color: AppColors.white),
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      selectedItemColor: AppColors.primary,
      unselectedItemColor: Colors.grey,
      backgroundColor: AppColors.white,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
    ),

    cardColor: AppColors.cardBg,
    dividerColor: Color(0xFFE0E0E0),
  );

  // ── Thème sombre ──────────────────────────────────────────────────────
  static ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.dark,
    ),
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.darkBg,

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.darkSurface,
      foregroundColor: AppColors.darkText,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(fontSize: 18,
          fontWeight: FontWeight.w700, color: AppColors.darkText),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(
            fontSize: 16, fontWeight: FontWeight.w700),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      labelStyle: const TextStyle(
          color: AppColors.darkTextSub, fontSize: 14),
      prefixIconColor: AppColors.primary,
      filled: true,
      fillColor: AppColors.darkCard,
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
              color: AppColors.primary, width: 2)),
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    ),

    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.coral,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12)),
      contentTextStyle: const TextStyle(color: AppColors.white),
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.darkTextSub,
      backgroundColor: AppColors.darkSurface,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
    ),

    cardColor: AppColors.darkCard,
    dividerColor: Color(0xFF3A3A3A),
  );

  static ThemeData get theme => lightTheme;
}