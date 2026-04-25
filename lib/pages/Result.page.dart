import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/theme/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../providers/language_provider.dart';

class ResultPage extends StatelessWidget {
  final String imagePath;
  final List<Map<String, dynamic>> labels;

  const ResultPage({
    super.key,
    required this.imagePath,
    required this.labels,
  });

  // ── Label à afficher selon langue ─────────────────────────────────────
  String _getLabel(BuildContext context, Map<String, dynamic> item) {
    final langCode = Provider.of<LanguageProvider>(
        context, listen: false).currentCode;
    switch (langCode) {
      case 'fr': return item['labelFr'] ?? item['label'] ?? '';
      case 'ar': return item['labelAr'] ?? item['label'] ?? '';
      default:   return item['label']   ?? '';
    }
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
        title: Text(l.objectsDetected, style: const TextStyle(
            color: Colors.white, fontWeight: FontWeight.w700)),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Column(children: [

          // ── Image scannée ──────────────────────────────────────────
          Container(
            width: double.infinity, height: 280,
            child: File(imagePath).existsSync()
                ? Image.file(File(imagePath), fit: BoxFit.cover)
                : Container(color: t.card,
                child: Icon(Icons.image_rounded,
                    size: 80, color: t.subText)),
          ),

          // ── Résultats ──────────────────────────────────────────────
          Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // Titre
                    Row(children: [
                      const Icon(Icons.auto_awesome_rounded,
                          color: AppColors.primary, size: 22),
                      const SizedBox(width: 8),
                      Text('${l.objectsDetected} (${labels.length})',
                          style: TextStyle(fontSize: 18,
                              fontWeight: FontWeight.w800, color: t.text)),
                    ]),

                    const SizedBox(height: 16),

                    // Liste résultats
                    ...labels.map((item) {
                      final displayLabel = _getLabel(context, item);
                      final labelEn      = item['label'] as String? ?? '';
                      final labelFr      = item['labelFr'] as String? ?? labelEn;
                      final labelAr      = item['labelAr'] as String? ?? labelEn;
                      final pct          = (item['confidence'] as double);
                      final confidence   = (pct * 100).toStringAsFixed(0);

                      final color = pct >= 0.85 ? AppColors.green
                          : pct >= 0.70 ? AppColors.yellow : AppColors.coral;

                      return Container(
                          margin: const EdgeInsets.only(bottom: 14),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                              color: t.card,
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [BoxShadow(color: t.shadow,
                                  blurRadius: 10, offset: const Offset(0, 3))]),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                Row(children: [
                                  Container(width: 46, height: 46,
                                      decoration: BoxDecoration(
                                          color: color.withOpacity(0.15),
                                          borderRadius: BorderRadius.circular(13)),
                                      child: Icon(Icons.label_rounded,
                                          color: color, size: 24)),
                                  const SizedBox(width: 14),
                                  Expanded(child: Text(displayLabel,
                                      style: TextStyle(fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: t.text))),
                                  Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 5),
                                      decoration: BoxDecoration(
                                          color: color.withOpacity(0.12),
                                          borderRadius: BorderRadius.circular(20)),
                                      child: Text('$confidence%',
                                          style: TextStyle(fontSize: 14,
                                              color: color, fontWeight: FontWeight.w700))),
                                ]),

                                const SizedBox(height: 12),

                                // Barre de confiance
                                ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: LinearProgressIndicator(
                                        value: pct, minHeight: 7,
                                        backgroundColor: color.withOpacity(0.15),
                                        color: color)),

                                const SizedBox(height: 12),

                                // Toutes les langues
                                Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                        color: t.bg,
                                        borderRadius: BorderRadius.circular(12)),
                                    child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                                        children: [
                                          _LangLabel('🇬🇧', labelEn, color),
                                          Container(width: 1, height: 30,
                                              color: t.divider),
                                          _LangLabel('🇫🇷', labelFr, color),
                                          Container(width: 1, height: 30,
                                              color: t.divider),
                                          _LangLabel('🇸🇦', labelAr, color),
                                        ])),
                              ]));
                    }).toList(),

                    const SizedBox(height: 10),

                    // Bouton retour scan
                    SizedBox(
                        width: double.infinity, height: 52,
                        child: ElevatedButton.icon(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.qr_code_scanner_rounded,
                              color: Colors.white),
                          label: Text(l.startScan, style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w700)),
                          style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14))),
                        )),
                  ])),
        ]),
      ),
    );
  }
}

class _LangLabel extends StatelessWidget {
  final String flag, label; final Color color;
  const _LangLabel(this.flag, this.label, this.color);
  @override
  Widget build(BuildContext context) => Column(children: [
    Text(flag, style: const TextStyle(fontSize: 20)),
    const SizedBox(height: 4),
    Text(label, style: TextStyle(fontSize: 12,
        fontWeight: FontWeight.w600, color: color),
        maxLines: 1, overflow: TextOverflow.ellipsis),
  ]);
}