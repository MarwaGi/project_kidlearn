import 'package:google_mlkit_translation/google_mlkit_translation.dart';
import 'package:google_mlkit_language_id/google_mlkit_language_id.dart';

class TranslationService {

  // ── Télécharger les modèles réellement ───────────────────────────────
  Future<void> downloadModels() async {
    try {
      final modelManager = OnDeviceTranslatorModelManager();
      final languages = [
        TranslateLanguage.french,
        TranslateLanguage.english,
        TranslateLanguage.arabic,
      ];
      for (final lang in languages) {
        final isDownloaded =
        await modelManager.isModelDownloaded(lang.bcpCode);
        if (!isDownloaded) {
          await modelManager.downloadModel(lang.bcpCode);
        }
      }
    } catch (e) {
      // continuer même si erreur de téléchargement
    }
  }

  // ── Détecter la langue du texte ───────────────────────────────────────
  Future<TranslateLanguage> _detectLanguage(String text) async {
    try {
      final identifier = LanguageIdentifier(confidenceThreshold: 0.3);
      final result = await identifier.identifyLanguage(text);
      await identifier.close();

      switch (result) {
        case 'fr': return TranslateLanguage.french;
        case 'ar': return TranslateLanguage.arabic;
        default:   return TranslateLanguage.english;
      }
    } catch (e) {
      return TranslateLanguage.english;
    }
  }

  // ── Traduire vers FR + EN + AR (logique exacte ancien projet) ─────────
  Future<Map<String, String>> translateAll(String text) async {
    final sourceLang = await _detectLanguage(text);

    String resultFr = text;
    String resultEn = text;
    String resultAr = text;

    try {
      if (sourceLang != TranslateLanguage.french) {
        final translator = OnDeviceTranslator(
          sourceLanguage: sourceLang,
          targetLanguage: TranslateLanguage.french,
        );
        resultFr = await translator.translateText(text);
        await translator.close();
      }

      if (sourceLang != TranslateLanguage.english) {
        final translator = OnDeviceTranslator(
          sourceLanguage: sourceLang,
          targetLanguage: TranslateLanguage.english,
        );
        resultEn = await translator.translateText(text);
        await translator.close();
      }

      if (sourceLang != TranslateLanguage.arabic) {
        final translator = OnDeviceTranslator(
          sourceLanguage: sourceLang,
          targetLanguage: TranslateLanguage.arabic,
        );
        resultAr = await translator.translateText(text);
        await translator.close();
      }
    } catch (e) {
      // retourner texte original en cas d'erreur
    }

    return {
      'fr': resultFr,
      'en': resultEn,
      'ar': resultAr,
    };
  }

  // ── Compatibilité ─────────────────────────────────────────────────────
  Future<String> translateToFrench(String text) async {
    final results = await translateAll(text);
    return results['fr'] ?? text;
  }

  Future<String> translateToArabic(String text) async {
    final results = await translateAll(text);
    return results['ar'] ?? text;
  }

  // ── Traduire vers une langue spécifique par code ──────────────────────
  // Utilisé pour traduire les labels ML Kit selon la langue de l'app
  Future<String> translateTo(String text, String targetCode) async {
    if (text.trim().isEmpty) return text;

    // Texte vient toujours de ML Kit → source = anglais
    final sourceLang = TranslateLanguage.english;

    final targetLang = _codeToLanguage(targetCode);
    if (targetLang == null) return text;

    // Si déjà en anglais → retourner tel quel
    if (targetLang == TranslateLanguage.english) return text;

    try {
      final translator = OnDeviceTranslator(
        sourceLanguage: sourceLang,
        targetLanguage: targetLang,
      );
      final result = await translator.translateText(text);
      await translator.close();
      return result;
    } catch (e) {
      return text;
    }
  }

  // ── Convertir code langue → TranslateLanguage ─────────────────────────
  TranslateLanguage? _codeToLanguage(String code) {
    switch (code) {
      case 'fr': return TranslateLanguage.french;
      case 'en': return TranslateLanguage.english;
      case 'ar': return TranslateLanguage.arabic;
      default:   return null;
    }
  }
}