import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider extends ChangeNotifier {
  Locale _locale = const Locale('fr'); // français par défaut

  Locale get locale => _locale;

  LanguageProvider() {
    _loadLanguage();
  }

  // ── Charger la langue sauvegardée ──────────────────────────────────────
  Future<void> _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final code  = prefs.getString('language') ?? 'fr';
    _locale = Locale(code);
    notifyListeners();
  }

  // ── Changer la langue ──────────────────────────────────────────────────
  Future<void> changeLanguage(String code) async {
    _locale = Locale(code);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', code);
    notifyListeners();
  }

  // ── Getters utiles ─────────────────────────────────────────────────────
  String get currentCode => _locale.languageCode;
  bool get isFrench  => currentCode == 'fr';
  bool get isEnglish => currentCode == 'en';
  bool get isArabic  => currentCode == 'ar';

  // ── Direction du texte (RTL pour l'arabe) ─────────────────────────────
  TextDirection get textDirection =>
      isArabic ? TextDirection.rtl : TextDirection.ltr;
}