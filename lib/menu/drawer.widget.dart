import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/theme/app_theme.dart';
import '../l10n/app_localizations.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});
  @override State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  final User? _user = FirebaseAuth.instance.currentUser;
  String? _photoBase64;
  bool    _loadingPhoto = true;

  String get _userName =>
      _user?.displayName?.isNotEmpty == true
          ? _user!.displayName!
          : _user?.email?.split('@').first ?? 'Utilisateur';
  String get _userEmail => _user?.email ?? '';
  String get _initial =>
      _userName.isNotEmpty ? _userName[0].toUpperCase() : 'U';

  @override
  void initState() { super.initState(); _loadPhoto(); }

  Future<void> _loadPhoto() async {
    if (_user == null) { setState(() => _loadingPhoto = false); return; }
    try {
      final doc = await FirebaseFirestore.instance
          .collection('users').doc(_user!.uid).get();
      if (mounted) setState(() {
        _photoBase64  = doc.data()?['photoBase64'];
        _loadingPhoto = false;
      });
    } catch (_) { if (mounted) setState(() => _loadingPhoto = false); }
  }

  void _go(BuildContext context, String route) {
    Navigator.pop(context); Navigator.pushNamed(context, route);
  }

  void _showLogoutDialog(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    Navigator.pop(context);
    showDialog(context: context, builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(l.logout, style: const TextStyle(
          fontWeight: FontWeight.bold, color: AppColors.primary)),
      content: Text(l.logoutConfirm),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx),
            child: Text(l.cancel, style: const TextStyle(color: Colors.grey))),
        ElevatedButton(
          onPressed: () async {
            Navigator.pop(ctx);
            await FirebaseAuth.instance.signOut();
            Navigator.pushNamedAndRemoveUntil(context, '/login', (r) => false);
          },
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.coral,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          child: Text(l.logout, style: const TextStyle(color: Colors.white)),
        ),
      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
    final t = AppDynamic(context);
    final l = AppLocalizations.of(context)!;

    return Drawer(
      width: MediaQuery.of(context).size.width * 0.80,
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Container(
        decoration: BoxDecoration(color: t.card,
            borderRadius: const BorderRadius.only(
                topRight: Radius.circular(30), bottomRight: Radius.circular(30))),
        child: Column(children: [

          // ── Header ────────────────────────────────────────────────────
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 50, bottom: 28, left: 24, right: 24),
            decoration: const BoxDecoration(gradient: AppColors.mainGradient,
                borderRadius: BorderRadius.only(
                    topRight: Radius.circular(30),
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40))),
            child: Stack(children: [
              Positioned(top: -10, right: -10, child: _bubble(90, 0.08)),
              Positioned(bottom: 0, left: -20, child: _bubble(70, 0.06)),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Stack(children: [
                  Container(width: 72, height: 72,
                      decoration: BoxDecoration(shape: BoxShape.circle,
                          color: Colors.white,
                          border: Border.all(color: AppColors.yellow, width: 3),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.15),
                              blurRadius: 12, offset: const Offset(0, 4))]),
                      child: ClipOval(child: _loadingPhoto
                          ? const Center(child: CircularProgressIndicator(
                          color: AppColors.primary, strokeWidth: 2))
                          : _photoBase64 != null
                          ? Image.memory(base64Decode(_photoBase64!),
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _initialWidget())
                          : _initialWidget())),
                  Positioned(bottom: 2, right: 2,
                      child: Container(width: 18, height: 18,
                          decoration: BoxDecoration(color: AppColors.green,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2)))),
                ]),
                const SizedBox(height: 14),
                Text(_userName, style: const TextStyle(fontSize: 18,
                    fontWeight: FontWeight.w800, color: Colors.white)),
                const SizedBox(height: 4),
                Row(children: [
                  const Icon(Icons.email_outlined, color: Colors.white60, size: 13),
                  const SizedBox(width: 5),
                  Expanded(child: Text(_userEmail, overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12, color: Colors.white70))),
                ]),
                const SizedBox(height: 14),
                Row(children: [
                  _statBadge('12', l.home),
                  const SizedBox(width: 10),
                  _statBadge('48', 'Vidéos'),
                  const SizedBox(width: 10),
                  _statBadge('5⭐', 'Niveau'),
                ]),
              ]),
            ]),
          ),

          // ── Menu ──────────────────────────────────────────────────────
          Expanded(child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            children: [
              _sectionLabel('MENU', t),
              const SizedBox(height: 6),
              _DrawerItem(icon: Icons.home_rounded, label: l.home,
                  color: AppColors.primary, isActive: true, t: t,
                  onTap: () => Navigator.pop(context)),
              _DrawerItem(icon: Icons.qr_code_scanner_rounded, label: l.scanner,
                  color: AppColors.coral, t: t,
                  onTap: () => _go(context, '/scan')),
              _DrawerItem(icon: Icons.translate_rounded, label: l.translation,
                  color: AppColors.primary, t: t,
                  onTap: () => _go(context, '/translate')),
              _DrawerItem(icon: Icons.history_rounded, label: l.history,
                  color: AppColors.yellow, t: t,
                  onTap: () => _go(context, '/history')),
              _DrawerItem(icon: Icons.emoji_events_rounded, label: 'Récompenses',
                  color: AppColors.green, t: t,
                  onTap: () => Navigator.pop(context)),
              _DrawerItem(icon: Icons.bar_chart_rounded, label: 'Progrès',
                  color: AppColors.purple, badge: '3', t: t,
                  onTap: () => Navigator.pop(context)),
              const SizedBox(height: 16),
              _sectionLabel('COMPTE', t),
              const SizedBox(height: 6),
              _DrawerItem(icon: Icons.person_rounded, label: l.profile,
                  color: AppColors.primary, t: t,
                  onTap: () => _go(context, '/profile')),
              _DrawerItem(icon: Icons.settings_rounded, label: l.settings,
                  color: Colors.blueGrey, t: t,
                  onTap: () => _go(context, '/settings')),
              _DrawerItem(icon: Icons.help_rounded, label: l.helpSupport,
                  color: AppColors.green, t: t,
                  onTap: () => Navigator.pop(context)),
            ],
          )),

          // ── Footer ────────────────────────────────────────────────────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(color: t.bg,
                borderRadius: const BorderRadius.only(
                    bottomRight: Radius.circular(30))),
            child: Column(children: [
              GestureDetector(
                onTap: () => _showLogoutDialog(context),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  decoration: BoxDecoration(
                      color: AppColors.coral.withOpacity(0.10),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                          color: AppColors.coral.withOpacity(0.3), width: 1.5)),
                  child: Row(mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.logout_rounded, color: AppColors.coral, size: 20),
                        const SizedBox(width: 8),
                        Text(l.logout, style: const TextStyle(
                            color: AppColors.coral, fontWeight: FontWeight.w700,
                            fontSize: 15)),
                      ]),
                ),
              ),
              const SizedBox(height: 10),
              Text('KidLearn v1.0.0', style: TextStyle(
                  fontSize: 11, color: t.subText)),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _initialWidget() => Center(child: Text(_initial, style: const TextStyle(
      fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.primary)));
  Widget _bubble(double size, double opacity) => Container(width: size, height: size,
      decoration: BoxDecoration(shape: BoxShape.circle,
          color: Colors.white.withOpacity(opacity)));
  Widget _statBadge(String value, String label) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.18),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white24)),
      child: Column(children: [
        Text(value, style: const TextStyle(fontSize: 13,
            fontWeight: FontWeight.w800, color: Colors.white)),
        Text(label, style: const TextStyle(fontSize: 9,
            color: Colors.white70, fontWeight: FontWeight.w500)),
      ]));
  Widget _sectionLabel(String label, AppDynamic t) => Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 2),
      child: Text(label, style: TextStyle(fontSize: 10,
          fontWeight: FontWeight.w700, color: t.subText, letterSpacing: 1.5)));
}

class _DrawerItem extends StatelessWidget {
  final IconData icon; final String label; final Color color;
  final bool isActive; final String? badge;
  final VoidCallback onTap; final AppDynamic t;
  const _DrawerItem({required this.icon, required this.label,
    required this.color, required this.onTap, required this.t,
    this.isActive = false, this.badge});
  @override
  Widget build(BuildContext context) => GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(vertical: 3),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
            color: isActive ? color.withOpacity(0.12) : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
            border: isActive ? Border.all(color: color.withOpacity(0.3), width: 1.5) : null),
        child: Row(children: [
          Container(width: 38, height: 38,
              decoration: BoxDecoration(
                  color: color.withOpacity(isActive ? 0.20 : 0.10),
                  borderRadius: BorderRadius.circular(10)),
              child: Icon(icon, color: color, size: 20)),
          const SizedBox(width: 14),
          Expanded(child: Text(label, style: TextStyle(fontSize: 15,
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              color: isActive ? color : t.text))),
          if (badge != null)
            Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
                child: Text(badge!, style: const TextStyle(fontSize: 11,
                    color: Colors.white, fontWeight: FontWeight.w700))),
          if (badge == null && !isActive)
            Icon(Icons.chevron_right_rounded, color: t.subText, size: 18),
        ]),
      ));
}