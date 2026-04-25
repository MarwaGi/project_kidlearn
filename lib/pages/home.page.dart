import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/theme/app_theme.dart';
import '../menu/drawer.widget.dart';
import '../l10n/app_localizations.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final User? _user = FirebaseAuth.instance.currentUser;

  String get _userName =>
      _user?.displayName?.isNotEmpty == true
          ? _user!.displayName!
          : _user?.email?.split('@').first ?? 'Utilisateur';

  final List<Map<String, dynamic>> _courses = [
    {'title': 'ABCD Learning',    'videos': '10 Videos', 'color': AppColors.coral,   'icon': Icons.abc_rounded},
    {'title': 'Identify Animals', 'videos': '8 Videos',  'color': AppColors.green,   'icon': Icons.pets_rounded},
    {'title': 'Identify Fruits',  'videos': '5 Videos',  'color': AppColors.purple,  'icon': Icons.eco_rounded},
    {'title': 'Numbers Learning', 'videos': '12 Videos', 'color': AppColors.primary, 'icon': Icons.calculate_rounded},
  ];

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Déconnexion', style: TextStyle(
            fontWeight: FontWeight.bold, color: AppColors.primary)),
        content: const Text('Tu veux vraiment te déconnecter ?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx),
              child: const Text('Annuler', style: TextStyle(color: Colors.grey))),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await FirebaseAuth.instance.signOut();
              Navigator.pushNamedAndRemoveUntil(context, '/login', (r) => false);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.coral,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
            child: const Text('Déconnecter', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // ── Avatar temps réel Firestore ───────────────────────────────────────
  Widget _buildAvatar(AppDynamic t) {
    return GestureDetector(
      onTap: () => _scaffoldKey.currentState?.openDrawer(),
      child: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users').doc(_user!.uid).snapshots(),
        builder: (context, snapshot) {
          String? photoBase64;
          if (snapshot.hasData && snapshot.data!.exists) {
            photoBase64 = (snapshot.data!.data()
            as Map<String, dynamic>?)?['photoBase64'];
          }
          return Container(
            width: 46, height: 46,
            decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.15),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                    color: AppColors.primary.withOpacity(0.3), width: 1.5)),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(13),
              child: snapshot.connectionState == ConnectionState.waiting
                  ? const Center(child: SizedBox(width: 18, height: 18,
                  child: CircularProgressIndicator(
                      color: AppColors.primary, strokeWidth: 2)))
                  : photoBase64 != null
                  ? Image.memory(base64Decode(photoBase64),
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                  const Icon(Icons.person_rounded,
                      color: AppColors.primary, size: 26))
                  : const Icon(Icons.person_rounded,
                  color: AppColors.primary, size: 26),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t  = AppDynamic(context);
    final l  = AppLocalizations.of(context)!; // ✅ textes traduits

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: t.bg,
      drawer: const AppDrawer(),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) {
          setState(() => _selectedIndex = i);
          if (i == 1) Navigator.pushNamed(context, '/scan');
          if (i == 2) Navigator.pushNamed(context, '/history');
          if (i == 3) Navigator.pushNamed(context, '/settings');
        },
        selectedItemColor: AppColors.primary,
        unselectedItemColor: t.subText,
        backgroundColor: t.surface,
        type: BottomNavigationBarType.fixed,
        elevation: 12,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        items: [
          BottomNavigationBarItem(icon: const Icon(Icons.home_rounded),         label: l.home),
          BottomNavigationBarItem(icon: const Icon(Icons.qr_code_scanner_rounded), label: l.scanner),
          BottomNavigationBarItem(icon: const Icon(Icons.history_rounded),      label: l.history),
          BottomNavigationBarItem(icon: const Icon(Icons.settings_rounded),     label: l.settings),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

            // ── Header ────────────────────────────────────────────────
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

              GestureDetector(
                onTap: () => _scaffoldKey.currentState?.openDrawer(),
                child: Row(children: [
                  _buildAvatar(t),
                  const SizedBox(width: 12),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Welcome', style: TextStyle(fontSize: 12, color: t.subText)),
                    Text(_userName, style: const TextStyle(fontSize: 16,
                        fontWeight: FontWeight.bold, color: AppColors.primary)),
                  ]),
                ]),
              ),

              Row(children: [
                _iconBtn(Icons.menu_rounded, AppColors.primary, t,
                        () => _scaffoldKey.currentState?.openDrawer()),
                const SizedBox(width: 10),
                _iconBtn(Icons.logout_rounded, AppColors.coral, t,
                        () => _showLogoutDialog(context)),
              ]),
            ]),

            const SizedBox(height: 20),

            // ── Bannière ──────────────────────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppColors.mainGradient,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 16, offset: const Offset(0, 6))],
              ),
              child: Stack(children: [
                Positioned(right: -10, top: -10,
                    child: Container(width: 80, height: 80,
                        decoration: BoxDecoration(shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.08)))),
                Row(children: [
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.welcomeUser(_userName),
                          style: const TextStyle(fontSize: 16,
                              fontWeight: FontWeight.w800, color: Colors.white)),
                      const SizedBox(height: 6),
                      Text(l.coursesCompleted,
                          style: const TextStyle(fontSize: 12, color: Colors.white70)),
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(value: 0.65, minHeight: 8,
                            backgroundColor: Colors.white.withOpacity(0.25),
                            color: AppColors.yellow),
                      ),
                      const SizedBox(height: 4),
                      const Text('65% complété',
                          style: TextStyle(fontSize: 11, color: Colors.white60)),
                    ],
                  )),
                  const SizedBox(width: 12),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/scan'),
                    child: Container(width: 54, height: 54,
                        decoration: BoxDecoration(color: AppColors.yellow,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [BoxShadow(
                                color: AppColors.yellow.withOpacity(0.4),
                                blurRadius: 10, offset: const Offset(0, 4))]),
                        child: const Icon(Icons.play_arrow_rounded,
                            color: Colors.white, size: 30)),
                  ),
                ]),
              ]),
            ),

            const SizedBox(height: 22),

            // ── Fonctionnalités ───────────────────────────────────────
            Text(l.features, style: TextStyle(fontSize: 18,
                fontWeight: FontWeight.bold, color: t.text)),
            const SizedBox(height: 14),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 14, mainAxisSpacing: 14,
              childAspectRatio: 0.90,
              children: [
                _FeatureCard(icon: Icons.qr_code_scanner_rounded,
                    title: 'Scanner', subtitle: 'Identifie objets et lettres',
                    color: AppColors.coral, t: t,
                    onTap: () => Navigator.pushNamed(context, '/scan')),
                _FeatureCard(icon: Icons.translate_rounded,
                    title: 'Traduction', subtitle: 'Traduis en plusieurs langues',
                    color: AppColors.primary, t: t,
                    onTap: () => Navigator.pushNamed(context, '/translate')),
                _FeatureCard(icon: Icons.history_rounded,
                    title: 'Historique', subtitle: 'Revois tes activités',
                    color: AppColors.yellow, t: t,
                    onTap: () => Navigator.pushNamed(context, '/history')),
                _FeatureCard(icon: Icons.settings_rounded,
                    title: 'Paramètres', subtitle: 'Personnalise ton expérience',
                    color: AppColors.green, t: t,
                    onTap: () => Navigator.pushNamed(context, '/settings')),
              ],
            ),

            const SizedBox(height: 24),

            // ── Cours ─────────────────────────────────────────────────
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text(l.popularCourses, style: TextStyle(fontSize: 18,
                  fontWeight: FontWeight.bold, color: t.text)),
              Text(l.seeAll, style: TextStyle(fontSize: 13,
                  fontWeight: FontWeight.w600, color: AppColors.primary)),
            ]),
            const SizedBox(height: 14),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, crossAxisSpacing: 14,
                  mainAxisSpacing: 14, childAspectRatio: 0.82),
              itemCount: _courses.length,
              itemBuilder: (_, i) {
                final c = _courses[i];
                return _CourseCard(title: c['title'], videos: c['videos'],
                    color: c['color'], icon: c['icon'], t: t);
              },
            ),

            const SizedBox(height: 20),
          ]),
        ),
      ),
    );
  }

  Widget _iconBtn(IconData icon, Color color, AppDynamic t, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
          width: 42, height: 42,
          decoration: BoxDecoration(
              color: t.card,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: t.shadow, blurRadius: 8,
                  offset: const Offset(0, 2))]),
          child: Icon(icon, color: color, size: 22)),
    );
  }
}

// ── Feature Card ──────────────────────────────────────────────────────────
class _FeatureCard extends StatelessWidget {
  final IconData icon; final String title, subtitle;
  final Color color; final AppDynamic t; final VoidCallback onTap;
  const _FeatureCard({required this.icon, required this.title,
    required this.subtitle, required this.color,
    required this.t, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            color: t.card,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [BoxShadow(color: color.withOpacity(0.15),
                blurRadius: 12, offset: const Offset(0, 4))]),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(width: double.infinity, height: 90,
              decoration: BoxDecoration(color: color,
                  borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(18))),
              child: Center(child: Icon(icon, size: 42, color: Colors.white))),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: TextStyle(fontSize: 13,
                  fontWeight: FontWeight.bold, color: t.text)),
              const SizedBox(height: 3),
              Text(subtitle, style: TextStyle(fontSize: 11, color: t.subText)),
            ]),
          ),
        ]),
      ),
    );
  }
}

// ── Course Card ───────────────────────────────────────────────────────────
class _CourseCard extends StatelessWidget {
  final String title, videos; final Color color;
  final IconData icon; final AppDynamic t;
  const _CourseCard({required this.title, required this.videos,
    required this.color, required this.icon, required this.t});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: t.card,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [BoxShadow(color: t.shadow,
              blurRadius: 12, offset: const Offset(0, 4))]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(height: 100,
            decoration: BoxDecoration(color: color,
                borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(18))),
            child: Center(child: Icon(icon, size: 48, color: Colors.white))),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, maxLines: 1, overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 13,
                    fontWeight: FontWeight.bold, color: t.text)),
            const SizedBox(height: 6),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text(videos, style: TextStyle(fontSize: 11, color: t.subText)),
              Container(width: 28, height: 28,
                  decoration: BoxDecoration(color: color.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8)),
                  child: Icon(Icons.play_arrow_rounded, color: color, size: 16)),
            ]),
          ]),
        ),
      ]),
    );
  }
}