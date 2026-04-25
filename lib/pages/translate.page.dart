import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '/theme/app_theme.dart';
import '../services/translation_service.dart';
import '../l10n/app_localizations.dart';

class TranslatePage extends StatefulWidget {
  const TranslatePage({super.key});
  @override State<TranslatePage> createState() => _TranslatePageState();
}

class _TranslatePageState extends State<TranslatePage> {
  final TextEditingController _controller        = TextEditingController();
  final TranslationService    _translationService = TranslationService();

  String _resultFr      = '';
  String _resultEn      = '';
  String _resultAr      = '';
  bool   _isTranslating = false;
  bool   _isDownloading = false;

  @override
  void initState() { super.initState(); _downloadModels(); }

  @override
  void dispose() { _controller.dispose(); super.dispose(); }

  Future<void> _downloadModels() async {
    setState(() => _isDownloading = true);
    await _translationService.downloadModels();
    if (mounted) setState(() => _isDownloading = false);
  }

  Future<void> _translate() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() { _isTranslating = true; _resultFr = ''; _resultEn = ''; _resultAr = ''; });
    try {
      final results = await _translationService.translateAll(text);
      if (mounted) setState(() {
        _resultEn = results['en'] ?? text;
        _resultFr = results['fr'] ?? text;
        _resultAr = results['ar'] ?? text;
        _isTranslating = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() => _isTranslating = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text('Erreur : $e'), backgroundColor: AppColors.coral,
            behavior: SnackBarBehavior.floating, duration: const Duration(seconds: 5),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            margin: const EdgeInsets.all(16)));
      }
    }
  }

  void _clearAll() => setState(() { _controller.clear(); _resultFr = ''; _resultEn = ''; _resultAr = ''; });

  void _copy(String text, AppLocalizations l) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(l.copied), duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating));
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
        title: Text(l.translateTitle, style: const TextStyle(
            color: Colors.white, fontWeight: FontWeight.w700)),
        centerTitle: true,
        actions: [IconButton(
            icon: const Icon(Icons.delete_outline_rounded, color: Colors.white),
            onPressed: _clearAll)],
      ),

      body: Column(children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
          decoration: const BoxDecoration(gradient: AppColors.mainGradient,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30))),
          child: Column(children: [
            if (_isDownloading)
              Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white38)),
                  child: Row(children: [
                    const SizedBox(width: 18, height: 18,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)),
                    const SizedBox(width: 10),
                    Expanded(child: Text(l.downloadingModels,
                        style: const TextStyle(color: Colors.white,
                            fontWeight: FontWeight.w600, fontSize: 12))),
                  ])),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              _LangChip('🇫🇷', 'Français'),
              const Icon(Icons.swap_horiz_rounded, color: Colors.white70, size: 20),
              _LangChip('🇬🇧', 'English'),
              const Icon(Icons.swap_horiz_rounded, color: Colors.white70, size: 20),
              _LangChip('🇸🇦', 'عربي'),
            ]),
          ]),
        ),

        Expanded(child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(children: [

            // Zone saisie
            Container(
                decoration: BoxDecoration(color: t.card,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: t.shadow,
                        blurRadius: 12, offset: const Offset(0, 4))]),
                child: Column(children: [
                  Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.08),
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(20))),
                      child: Row(children: [
                        const Icon(Icons.edit_rounded, color: AppColors.primary, size: 16),
                        const SizedBox(width: 8),
                        Text(l.translateHint, style: const TextStyle(fontSize: 12,
                            fontWeight: FontWeight.w600, color: AppColors.primary)),
                        const Spacer(),
                        Text('${_controller.text.length}/200',
                            style: TextStyle(fontSize: 11, color: t.subText)),
                      ])),
                  TextField(controller: _controller, maxLines: 3, maxLength: 200,
                      style: TextStyle(fontSize: 16, color: t.text, height: 1.5),
                      onChanged: (_) => setState(() {}),
                      decoration: InputDecoration(
                          hintText: l.translateHint,
                          hintStyle: TextStyle(color: t.fieldHint),
                          border: InputBorder.none, counterText: '',
                          contentPadding: const EdgeInsets.all(16))),
                  Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: SizedBox(
                          width: double.infinity, height: 52,
                          child: ElevatedButton(
                            onPressed: (_isTranslating || _isDownloading) ? null : _translate,
                            style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                disabledBackgroundColor: Colors.grey.shade300,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                elevation: 4),
                            child: (_isTranslating || _isDownloading)
                                ? Row(mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const SizedBox(width: 20, height: 20,
                                      child: CircularProgressIndicator(
                                          color: Colors.white, strokeWidth: 2)),
                                  const SizedBox(width: 10),
                                  Text(l.translating, style: const TextStyle(
                                      color: Colors.white, fontWeight: FontWeight.bold)),
                                ])
                                : Row(mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.translate_rounded, color: Colors.white),
                                  const SizedBox(width: 8),
                                  Text(l.translateBtn, style: const TextStyle(
                                      fontSize: 16, color: Colors.white,
                                      fontWeight: FontWeight.bold)),
                                ]),
                          ))),
                ])),

            const SizedBox(height: 20),

            // Résultats
            if (_resultEn.isNotEmpty)
              Container(
                  width: double.infinity,
                  decoration: BoxDecoration(color: t.card,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(color: t.shadow,
                          blurRadius: 12, offset: const Offset(0, 4))]),
                  child: Column(children: [
                    Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                            color: AppColors.green.withOpacity(0.10),
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(20))),
                        child: Row(children: [
                          const Icon(Icons.check_circle_rounded, color: AppColors.green, size: 18),
                          const SizedBox(width: 8),
                          Text(l.translationDone, style: const TextStyle(fontSize: 13,
                              fontWeight: FontWeight.w700, color: AppColors.green)),
                          const Spacer(),
                          GestureDetector(
                              onTap: () => _copy(
                                  '🇬🇧 $_resultEn\n🇫🇷 $_resultFr\n🇸🇦 $_resultAr', l),
                              child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                      color: AppColors.primary.withOpacity(0.12),
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Row(children: [
                                    const Icon(Icons.copy_rounded, color: AppColors.primary, size: 13),
                                    const SizedBox(width: 4),
                                    Text(l.copyAll, style: const TextStyle(fontSize: 11,
                                        color: AppColors.primary, fontWeight: FontWeight.w600)),
                                  ]))),
                        ])),
                    _ResultRow(flag: '🇬🇧', language: 'English', text: _resultEn,
                        color: const Color(0xFF448AFF), t: t,
                        onCopy: () => _copy(_resultEn, l)),
                    Divider(height: 1, color: t.divider, indent: 16, endIndent: 16),
                    _ResultRow(flag: '🇫🇷', language: 'Français', text: _resultFr,
                        color: AppColors.purple, t: t,
                        onCopy: () => _copy(_resultFr, l)),
                    Divider(height: 1, color: t.divider, indent: 16, endIndent: 16),
                    _ResultRow(flag: '🇸🇦', language: 'العربية', text: _resultAr,
                        color: AppColors.coral, isArabic: true, t: t,
                        onCopy: () => _copy(_resultAr, l)),
                  ])),

            const SizedBox(height: 30),
          ]),
        )),
      ]),
    );
  }
}

class _LangChip extends StatelessWidget {
  final String flag, label;
  const _LangChip(this.flag, this.label);
  @override
  Widget build(BuildContext context) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.20),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white38)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Text(flag, style: const TextStyle(fontSize: 16)),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 12,
            color: Colors.white, fontWeight: FontWeight.w600)),
      ]));
}

class _ResultRow extends StatelessWidget {
  final String flag, language, text; final Color color;
  final bool isArabic; final AppDynamic t; final VoidCallback onCopy;
  const _ResultRow({required this.flag, required this.language, required this.text,
    required this.color, required this.t, required this.onCopy, this.isArabic = false});
  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(flag, style: const TextStyle(fontSize: 32)),
        const SizedBox(width: 14),
        Expanded(child: Column(
            crossAxisAlignment: isArabic ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              Text(language, style: TextStyle(fontSize: 12, color: t.subText)),
              const SizedBox(height: 6),
              Text(text.isEmpty ? '...' : text,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color),
                  textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr),
            ])),
        GestureDetector(onTap: onCopy,
            child: Container(margin: const EdgeInsets.only(left: 8),
                width: 32, height: 32,
                decoration: BoxDecoration(color: color.withOpacity(0.10),
                    borderRadius: BorderRadius.circular(8)),
                child: Icon(Icons.copy_rounded, color: color, size: 16))),
      ]));
}