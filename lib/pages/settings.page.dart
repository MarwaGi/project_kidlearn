import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '/theme/app_theme.dart';
import '../providers/theme_provider.dart';
import '../providers/language_provider.dart';
import '../services/notification_service.dart';
import '../l10n/app_localizations.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final User? _user = FirebaseAuth.instance.currentUser;

  String get _userName => _user?.displayName?.isNotEmpty == true
      ? _user!.displayName!
      : _user?.email?.split('@').first ?? 'Utilisateur';
  String get _userEmail => _user?.email ?? '';
  String get _initial =>
      _userName.isNotEmpty ? _userName[0].toUpperCase() : 'U';

  bool _notifications = true;
  bool _sound = true;
  bool _vibration = false;

  @override
  void initState() {
    super.initState();
    _loadPrefs();
  }

  Future<void> _loadPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _notifications = prefs.getBool('notifications') ?? true;
      _sound = prefs.getBool('sound') ?? true;
      _vibration = prefs.getBool('vibration') ?? false;
    });
  }

  Future<void> _savePref(String key, dynamic value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is bool) await prefs.setBool(key, value);
    if (value is String) await prefs.setString(key, value);
  }

  Widget _buildAvatar() {
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(_user!.uid)
          .snapshots(),
      builder: (context, snapshot) {
        String? photoBase64;
        if (snapshot.hasData && snapshot.data!.exists) {
          photoBase64 =
          (snapshot.data!.data() as Map<String, dynamic>?)?['photoBase64'];
        }
        return Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(color: AppColors.yellow, width: 3),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 4))
              ]),
          child: ClipOval(
              child: snapshot.connectionState == ConnectionState.waiting
                  ? const Center(
                  child: CircularProgressIndicator(
                      color: AppColors.primary, strokeWidth: 2))
                  : photoBase64 != null
                  ? Image.memory(base64Decode(photoBase64),
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _initialWidget())
                  : _initialWidget()),
        );
      },
    );
  }

  Widget _initialWidget() => Center(
      child: Text(_initial,
          style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              color: AppColors.primary)));

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDark;
    final t = AppDynamic(context);
    final l = AppLocalizations.of(context)!;
    final bgCard = isDark ? AppColors.darkCard : Colors.white;
    final textColor = isDark ? AppColors.darkText : AppColors.textDark;
    final subColor = isDark ? AppColors.darkTextSub : Colors.grey;

    return Scaffold(
      backgroundColor: t.bg,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        leading: IconButton(
            icon:
            const Icon(Icons.arrow_back_ios_rounded, color: Colors.white),
            onPressed: () => Navigator.pop(context)),
        title: Text(l.settingsTitle,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.w700)),
        centerTitle: true,
      ),
      body: Column(children: [
        // ── Header ──────────────────────────────────────────────────────
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
          decoration: const BoxDecoration(
              gradient: AppColors.mainGradient,
              borderRadius:
              BorderRadius.vertical(bottom: Radius.circular(30))),
          child: Row(children: [
            _buildAvatar(),
            const SizedBox(width: 16),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_userName,
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: Colors.white)),
                      const SizedBox(height: 4),
                      Row(children: [
                        const Icon(Icons.email_outlined,
                            color: Colors.white60, size: 13),
                        const SizedBox(width: 5),
                        Expanded(
                            child: Text(_userEmail,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontSize: 12, color: Colors.white70))),
                      ]),
                      const SizedBox(height: 8),
                      Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.20),
                              borderRadius: BorderRadius.circular(20)),
                          child: Row(mainAxisSize: MainAxisSize.min, children: [
                            const Icon(Icons.verified_rounded,
                                color: Colors.white70, size: 12),
                            const SizedBox(width: 4),
                            Text(l.activeAccount,
                                style: const TextStyle(
                                    fontSize: 11,
                                    color: Colors.white70,
                                    fontWeight: FontWeight.w600)),
                          ])),
                    ])),
            GestureDetector(
                onTap: () => Navigator.pushNamed(context, '/profile'),
                child: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.20),
                        borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.edit_rounded,
                        color: Colors.white, size: 18))),
          ]),
        ),

        Expanded(
            child: ListView(padding: const EdgeInsets.all(20), children: [

              // ── Préférences ────────────────────────────────────────────────
              _sectionTitle(l.preferences, subColor),
              _buildCard(
                  bgCard,
                  Column(children: [
                    _SwitchTile(
                        icon: Icons.dark_mode_rounded,
                        color: AppColors.purple,
                        title: l.darkMode,
                        subtitle: l.darkModeSubtitle,
                        value: isDark,
                        textColor: textColor,
                        subColor: subColor,
                        onChanged: (_) async {
                          await themeProvider.toggleTheme();
                          _savePref('darkMode', themeProvider.isDark);
                        }),
                    _divider(isDark),
                    _SwitchTile(
                        icon: Icons.notifications_rounded,
                        color: AppColors.coral,
                        title: l.notifications,
                        subtitle: l.notificationsSubtitle,
                        value: _notifications,
                        textColor: textColor,
                        subColor: subColor,
                        onChanged: (v) async {
                          setState(() => _notifications = v);
                          _savePref('notifications', v);
                          if (v) {
                            await NotificationService().scheduleDailyNotification();
                          } else {
                            await NotificationService().cancelAll();
                          }
                        }),
                    _divider(isDark),
                    _SwitchTile(
                        icon: Icons.volume_up_rounded,
                        color: AppColors.green,
                        title: l.sounds,
                        subtitle: l.soundsSubtitle,
                        value: _sound,
                        textColor: textColor,
                        subColor: subColor,
                        onChanged: (v) {
                          setState(() => _sound = v);
                          _savePref('sound', v);
                        }),
                    _divider(isDark),
                    _SwitchTile(
                        icon: Icons.vibration_rounded,
                        color: AppColors.yellow,
                        title: l.vibration,
                        subtitle: l.vibrationSubtitle,
                        value: _vibration,
                        textColor: textColor,
                        subColor: subColor,
                        onChanged: (v) {
                          setState(() => _vibration = v);
                          _savePref('vibration', v);
                        }),
                  ])),

              // ── Langue ──────────────────────────────────────────────────
              const SizedBox(height: 16),
              _sectionTitle(l.language, subColor),
              _buildCard(
                  bgCard,
                  Column(children: [
                    _LangTile(
                        flag: '🇫🇷',
                        label: 'Français',
                        code: 'fr',
                        textColor: textColor,
                        subColor: subColor),
                    _divider(isDark),
                    _LangTile(
                        flag: '🇬🇧',
                        label: 'English',
                        code: 'en',
                        textColor: textColor,
                        subColor: subColor),
                    _divider(isDark),
                    _LangTile(
                        flag: '🇸🇦',
                        label: 'عربي',
                        code: 'ar',
                        textColor: textColor,
                        subColor: subColor),
                  ])),

              // ── Compte ──────────────────────────────────────────────────
              const SizedBox(height: 16),
              _sectionTitle(l.account, subColor),
              _buildCard(
                  bgCard,
                  Column(children: [
                    _ActionTile(
                        icon: Icons.person_rounded,
                        color: AppColors.primary,
                        title: l.editProfile,
                        subtitle: l.editProfileSubtitle,
                        textColor: textColor,
                        subColor: subColor,
                        onTap: () => Navigator.pushNamed(context, '/profile')),
                    _divider(isDark),
                    _ActionTile(
                        icon: Icons.lock_rounded,
                        color: AppColors.yellow,
                        title: l.changePassword,
                        subtitle: l.changePasswordSubtitle,
                        textColor: textColor,
                        subColor: subColor,
                        onTap: () => Navigator.pushNamed(context, '/profile')),
                  ])),

              // ── À propos ────────────────────────────────────────────────
              const SizedBox(height: 16),
              _sectionTitle(l.about, subColor),
              _buildCard(
                  bgCard,
                  Column(children: [
                    _ActionTile(
                        icon: Icons.info_rounded,
                        color: Colors.blueGrey,
                        title: l.appVersion,
                        subtitle: 'KidLearn v1.0.0',
                        textColor: textColor,
                        subColor: subColor,
                        trailing: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                                color: AppColors.green.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(20)),
                            child: const Text('Récent',
                                style: TextStyle(
                                    fontSize: 11,
                                    color: AppColors.green,
                                    fontWeight: FontWeight.w600)))),
                    _divider(isDark),
                    _ActionTile(
                        icon: Icons.help_rounded,
                        color: AppColors.green,
                        title: l.helpSupport,
                        subtitle: l.helpSupportSubtitle,
                        textColor: textColor,
                        subColor: subColor,
                        onTap: () {}),
                    _divider(isDark),

                    // ✅ Bouton test notification
                    _ActionTile(
                        icon: Icons.notifications_active_rounded,
                        color: AppColors.primary,
                        title: '🔔 Tester la notification',
                        subtitle: 'Envoie une notification immédiate',
                        textColor: textColor,
                        subColor: subColor,
                        onTap: () async {
                          await NotificationService().sendTestNotification();
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                content: const Text('✅ Notification envoyée !'),
                                backgroundColor: AppColors.green,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                                margin: const EdgeInsets.all(16)));
                          }
                        }),
                  ])),

              const SizedBox(height: 30),
            ])),
      ]),
    );
  }

  Widget _sectionTitle(String title, Color color) => Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 4, left: 4),
      child: Text(title,
          style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: color,
              letterSpacing: 1.2)));

  Widget _buildCard(Color bg, Widget child) => Container(
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 2))
          ]),
      child: child);

  Widget _divider(bool isDark) => Divider(
      height: 1,
      indent: 16,
      endIndent: 16,
      color: isDark ? AppColors.darkBg : Colors.grey.shade100);
}

// ── Widgets réutilisables ────────────────────────────────────────────────

class _SwitchTile extends StatelessWidget {
  final IconData icon;
  final Color color, textColor, subColor;
  final String title, subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SwitchTile(
      {required this.icon,
        required this.color,
        required this.title,
        required this.subtitle,
        required this.value,
        required this.textColor,
        required this.subColor,
        required this.onChanged});

  @override
  Widget build(BuildContext context) => ListTile(
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: color, size: 22)),
      title: Text(title,
          style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: textColor)),
      subtitle:
      Text(subtitle, style: TextStyle(fontSize: 12, color: subColor)),
      trailing: Switch(
          value: value, onChanged: onChanged, activeColor: AppColors.primary));
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final Color color, textColor, subColor;
  final String title, subtitle;
  final VoidCallback? onTap;
  final Widget? trailing;

  const _ActionTile(
      {required this.icon,
        required this.color,
        required this.title,
        required this.subtitle,
        required this.textColor,
        required this.subColor,
        this.onTap,
        this.trailing});

  @override
  Widget build(BuildContext context) => ListTile(
      onTap: onTap,
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: color, size: 22)),
      title: Text(title,
          style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: textColor)),
      subtitle:
      Text(subtitle, style: TextStyle(fontSize: 12, color: subColor)),
      trailing: trailing ??
          Icon(Icons.chevron_right_rounded, color: subColor, size: 20));
}

class _LangTile extends StatelessWidget {
  final String flag, label, code;
  final Color textColor, subColor;

  const _LangTile(
      {required this.flag,
        required this.label,
        required this.code,
        required this.textColor,
        required this.subColor});

  @override
  Widget build(BuildContext context) {
    final langProvider = Provider.of<LanguageProvider>(context);
    final isSelected = langProvider.currentCode == code;
    return ListTile(
        onTap: () => langProvider.changeLanguage(code),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: Text(flag, style: const TextStyle(fontSize: 28)),
        title: Text(label,
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: textColor)),
        trailing: isSelected
            ? const Icon(Icons.check_circle_rounded,
            color: AppColors.primary, size: 24)
            : Icon(Icons.radio_button_unchecked_rounded,
            color: subColor, size: 24));
  }
}