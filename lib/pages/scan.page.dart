import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '/theme/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../services/ml_service.dart';
import '../services/translation_service.dart';
import '../services/database_service.dart';
import '../services/sound_service.dart';
import 'result.page.dart';

class ScanPage extends StatefulWidget {
  const ScanPage({super.key});
  @override State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  File?             _selectedImage;
  bool              _isAnalyzing = false;
  final ImagePicker        _picker     = ImagePicker();
  final MlService          _mlService  = MlService();
  final TranslationService _translator = TranslationService();
  final DatabaseService    _db         = DatabaseService();
  final SoundService       _sound      = SoundService();

  // ── Choisir une image ─────────────────────────────────────────────────
  Future<void> _pickImage(ImageSource source) async {
    final XFile? photo = await _picker.pickImage(source: source);
    if (photo != null) {
      setState(() => _selectedImage = File(photo.path));
    }
  }

  // ── Analyser l'image (logique exacte ancien projet) ───────────────────
  Future<void> _analyzeImage() async {
    if (_selectedImage == null) return;
    setState(() => _isAnalyzing = true);

    try {
      final labels = await _mlService.analyzeImage(_selectedImage!.path);

      if (labels.isEmpty) {
        _showError('Aucun objet détecté. Essaie avec une autre image !');
        setState(() => _isAnalyzing = false);
        return;
      }

      // ── Traduire chaque label EN → FR + AR ────────────────────────
      List<Map<String, dynamic>> translatedLabels = [];
      for (final item in labels) {
        final labelEn    = item['label'] as String;
        final confidence = item['confidence'] as double;

        String labelFr = labelEn;
        String labelAr = labelEn;
        try {
          labelFr = await _translator.translateTo(labelEn, 'fr');
          labelAr = await _translator.translateTo(labelEn, 'ar');
        } catch (_) {}

        translatedLabels.add({
          'label':      labelEn,
          'labelFr':    labelFr,
          'labelAr':    labelAr,
          'confidence': confidence,
        });
      }

      // ── Sauvegarder SEULEMENT le meilleur (fort pourcentage) ─────
      if (translatedLabels.isNotEmpty) {
        final best = translatedLabels.first;
        await _db.insertResult(
          best['label']   as String,
          best['labelFr'] as String,
          best['labelAr'] as String,
          _selectedImage!.path,
        );
        await _sound.playSave();      // ✅ son sauvegarde
      }

      await _sound.playSuccess();     // ✅ son succès scan

      // ── Naviguer vers ResultPage ──────────────────────────────────
      if (mounted) {
        Navigator.push(context, MaterialPageRoute(
            builder: (_) => ResultPage(
              imagePath: _selectedImage!.path,
              labels:    translatedLabels,
            )));
      }
    } catch (e) {
      _showError('Erreur lors de l\'analyse : $e');
    }

    if (mounted) setState(() => _isAnalyzing = false);
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(message),
        backgroundColor: AppColors.coral,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16)));
  }

  void _showImageSourceDialog(AppDynamic t, AppLocalizations l) {
    showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (_) => Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(color: t.card,
                borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24))),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Container(width: 40, height: 4,
                  decoration: BoxDecoration(color: t.divider,
                      borderRadius: BorderRadius.circular(2))),
              const SizedBox(height: 20),
              Text(l.chooseImage, style: TextStyle(fontSize: 18,
                  fontWeight: FontWeight.w800, color: t.text)),
              const SizedBox(height: 24),
              Row(children: [
                Expanded(child: _SourceBtn(
                    icon: Icons.camera_alt_rounded, label: l.camera,
                    color: AppColors.primary,
                    onTap: () { Navigator.pop(context); _pickImage(ImageSource.camera); })),
                const SizedBox(width: 16),
                Expanded(child: _SourceBtn(
                    icon: Icons.photo_library_rounded, label: l.gallery,
                    color: AppColors.yellow,
                    onTap: () { Navigator.pop(context); _pickImage(ImageSource.gallery); })),
              ]),
              const SizedBox(height: 16),
            ])));
  }

  @override
  Widget build(BuildContext context) {
    final t = AppDynamic(context);
    final l = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: t.bg,
      appBar: AppBar(
        backgroundColor: AppColors.primary, elevation: 0,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_rounded, color: Colors.white),
            onPressed: () => Navigator.pop(context)),
        title: Text(l.scanner, style: const TextStyle(
            color: Colors.white, fontWeight: FontWeight.w700)),
        centerTitle: true,
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(children: [

            const SizedBox(height: 20),

            // ── Zone image ─────────────────────────────────────────
            Expanded(
              child: GestureDetector(
                onTap: () => _showImageSourceDialog(t, l),
                child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                        color: t.card,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                            color: _selectedImage != null
                                ? AppColors.primary : t.border, width: 2),
                        boxShadow: [BoxShadow(color: t.shadow,
                            blurRadius: 16, offset: const Offset(0, 6))]),
                    child: _selectedImage != null
                        ? ClipRRect(
                        borderRadius: BorderRadius.circular(22),
                        child: Image.file(_selectedImage!, fit: BoxFit.cover))
                        : Column(mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                  color: AppColors.primary.withOpacity(0.10),
                                  shape: BoxShape.circle),
                              child: const Icon(Icons.add_a_photo_rounded,
                                  size: 60, color: AppColors.primary)),
                          const SizedBox(height: 20),
                          Text(l.tapToChoose,
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 18,
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600, height: 1.5)),
                          const SizedBox(height: 10),
                          Text(l.cameraOrGallery,
                              style: TextStyle(fontSize: 14,
                                  color: t.subText)),
                        ])),
              ),
            ),

            const SizedBox(height: 20),

            // ── Boutons galerie / caméra ────────────────────────────
            Row(children: [
              Expanded(child: _ActionBtn(
                  icon: Icons.photo_library_rounded, label: l.gallery,
                  color: AppColors.primary, t: t,
                  onTap: () => _pickImage(ImageSource.gallery))),
              const SizedBox(width: 16),
              Expanded(child: _ActionBtn(
                  icon: Icons.camera_alt_rounded, label: l.camera,
                  color: AppColors.yellow, t: t,
                  onTap: () => _pickImage(ImageSource.camera))),
            ]),

            const SizedBox(height: 16),

            // ── Bouton analyser ─────────────────────────────────────
            SizedBox(
                width: double.infinity, height: 58,
                child: ElevatedButton(
                  onPressed: (_selectedImage != null && !_isAnalyzing)
                      ? _analyzeImage : null,
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      disabledBackgroundColor: Colors.grey.shade300,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      elevation: 4),
                  child: _isAnalyzing
                      ? Row(mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(width: 22, height: 22,
                            child: CircularProgressIndicator(
                                color: Colors.white, strokeWidth: 2)),
                        const SizedBox(width: 10),
                        Text(l.analyzing, style: const TextStyle(
                            fontSize: 16, color: Colors.white,
                            fontWeight: FontWeight.bold)),
                      ])
                      : Row(mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.search_rounded, color: Colors.white),
                        const SizedBox(width: 8),
                        Text(l.analyzeImage, style: const TextStyle(
                            fontSize: 16, color: Colors.white,
                            fontWeight: FontWeight.bold)),
                      ]),
                )),

            const SizedBox(height: 24),
          ]),
        ),
      ),
    );
  }
}

class _ActionBtn extends StatelessWidget {
  final IconData icon; final String label;
  final Color color; final AppDynamic t; final VoidCallback onTap;
  const _ActionBtn({required this.icon, required this.label,
    required this.color, required this.t, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(
      onTap: onTap,
      child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
              color: color.withOpacity(0.10),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: color.withOpacity(0.3))),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(icon, color: color),
            const SizedBox(width: 8),
            Text(label, style: TextStyle(color: color,
                fontWeight: FontWeight.bold, fontSize: 15)),
          ])));
}

class _SourceBtn extends StatelessWidget {
  final IconData icon; final String label;
  final Color color; final VoidCallback onTap;
  const _SourceBtn({required this.icon, required this.label,
    required this.color, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(
      onTap: onTap,
      child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
              color: color.withOpacity(0.10),
              borderRadius: BorderRadius.circular(16)),
          child: Column(children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 8),
            Text(label, style: TextStyle(fontWeight: FontWeight.bold,
                color: color)),
          ])));
}