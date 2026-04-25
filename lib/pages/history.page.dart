import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/theme/app_theme.dart';
import '../l10n/app_localizations.dart';
import '../services/database_service.dart';
import '../providers/language_provider.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});
  @override State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  final DatabaseService _db = DatabaseService();
  List<Map<String, dynamic>> _history = [];
  bool _isLoading = true;

  @override
  void initState() { super.initState(); _loadHistory(); }

  Future<void> _loadHistory() async {
    final history = await _db.getHistory();
    if (mounted) setState(() { _history = history; _isLoading = false; });
  }

  Future<void> _deleteItem(int id) async {
    await _db.deleteResult(id);
    _loadHistory();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: const Text('🗑️ Supprimé !'),
          backgroundColor: AppColors.coral,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          margin: const EdgeInsets.all(16)));
    }
  }

  Future<void> _clearAll(AppLocalizations l) async {
    showDialog(context: context, builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(l.historyTitle, style: const TextStyle(
            fontWeight: FontWeight.bold, color: AppColors.primary)),
        content: const Text('Supprimer tout l\'historique ?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx),
              child: Text(l.cancel, style: const TextStyle(color: Colors.grey))),
          ElevatedButton(
              onPressed: () async {
                Navigator.pop(ctx);
                await _db.clearAll();
                _loadHistory();
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.coral,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12))),
              child: Text(l.delete, style: const TextStyle(color: Colors.white))),
        ]));
  }

  // ── Label selon langue ────────────────────────────────────────────────
  String _getLabel(Map<String, dynamic> item) {
    final langCode = Provider.of<LanguageProvider>(
        context, listen: false).currentCode;
    switch (langCode) {
      case 'fr': return item['labelFr'] ?? item['labelEn'] ?? '';
      case 'ar': return item['labelAr'] ?? item['labelEn'] ?? '';
      default:   return item['labelEn'] ?? '';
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
        title: Text(l.historyTitle, style: const TextStyle(
            color: Colors.white, fontWeight: FontWeight.w700)),
        centerTitle: true,
        actions: [
          if (_history.isNotEmpty)
            IconButton(
                icon: const Icon(Icons.delete_sweep_rounded, color: Colors.white),
                onPressed: () => _clearAll(l)),
        ],
      ),

      body: _isLoading
          ? const Center(child: CircularProgressIndicator(
          color: AppColors.primary, strokeWidth: 2.5))
          : _history.isEmpty
          ? Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Text('📭', style: TextStyle(fontSize: 70)),
        const SizedBox(height: 20),
        Text('Aucune découverte encore !', style: TextStyle(
            fontSize: 20, fontWeight: FontWeight.bold,
            color: t.text)),
        const SizedBox(height: 10),
        Text('Scanner un objet pour commencer',
            style: TextStyle(fontSize: 14, color: t.subText)),
      ]))
          : RefreshIndicator(
          onRefresh: _loadHistory,
          color: AppColors.primary,
          child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20,
                  vertical: 16),
              itemCount: _history.length,
              itemBuilder: (_, i) {
                final item = _history[i];
                return _HistoryCard(
                    item:     item,
                    label:    _getLabel(item),
                    t:        t,
                    onDelete: () => _deleteItem(item['id'] as int));
              })),
    );
  }
}

// ── History Card — même structure que l'ancien projet ─────────────────────
class _HistoryCard extends StatelessWidget {
  final Map<String, dynamic> item;
  final String      label;
  final AppDynamic  t;
  final VoidCallback onDelete;

  const _HistoryCard({required this.item, required this.label,
    required this.t, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    // Formater la date
    String formattedDate = '';
    try {
      final date = DateTime.parse(item['date'] as String);
      formattedDate =
      '${date.day}/${date.month}/${date.year} '
          '${date.hour}:${date.minute.toString().padLeft(2, '0')}';
    } catch (_) {}

    final imagePath = item['imagePath'] as String? ?? '';
    final hasImage  = imagePath.isNotEmpty && File(imagePath).existsSync();

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
          color: t.card,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: t.shadow,
              blurRadius: 12, offset: const Offset(0, 4))]),
      child: Row(children: [

        // ── Image (comme l'ancien projet) ─────────────────────────
        ClipRRect(
          borderRadius: const BorderRadius.horizontal(
              left: Radius.circular(20)),
          child: hasImage
              ? Image.file(File(imagePath),
              width: 90, height: 90, fit: BoxFit.cover)
              : Container(width: 90, height: 90,
              color: AppColors.primary.withOpacity(0.10),
              child: const Icon(Icons.image_not_supported_rounded,
                  color: AppColors.primary, size: 32)),
        ),

        // ── Infos (comme l'ancien projet) ─────────────────────────
        Expanded(
          child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // Label principal selon langue
                    Text(label, style: TextStyle(fontSize: 18,
                        fontWeight: FontWeight.bold, color: t.text),
                        maxLines: 1, overflow: TextOverflow.ellipsis),

                    const SizedBox(height: 4),

                    // EN + AR
                    Text(
                        '🇬🇧 ${item['labelEn'] ?? ''}  '
                            '🇸🇦 ${item['labelAr'] ?? ''}',
                        style: TextStyle(fontSize: 12, color: t.subText),
                        maxLines: 1, overflow: TextOverflow.ellipsis),

                    const SizedBox(height: 6),

                    // Date
                    Text(formattedDate,
                        style: TextStyle(fontSize: 11, color: t.subText)),
                  ])),
        ),

        // ── Bouton supprimer (comme l'ancien projet) ───────────────
        GestureDetector(
            onTap: onDelete,
            child: Container(
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    color: AppColors.coral.withOpacity(0.10),
                    borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.delete_outline_rounded,
                    color: AppColors.coral, size: 22))),
      ]),
    );
  }
}