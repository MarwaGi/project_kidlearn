import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import '/theme/app_theme.dart';
import '../l10n/app_localizations.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});
  @override State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  User? _user = FirebaseAuth.instance.currentUser;
  final _firestore = FirebaseFirestore.instance;
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  bool _isEditing = false, _isLoading = false,
      _isSaving = false, _isUploadingPhoto = false;
  String? _photoBase64;

  String get _userName => _user?.displayName?.isNotEmpty == true
      ? _user!.displayName! : _user?.email?.split('@').first ?? 'Utilisateur';
  String get _userEmail => _user?.email ?? '';
  String get _initial => _userName.isNotEmpty ? _userName[0].toUpperCase() : 'U';

  @override
  void initState() {
    super.initState();
    _nameController  = TextEditingController(text: _userName);
    _emailController = TextEditingController(text: _userEmail);
    _loadPhoto();
  }

  @override
  void dispose() { _nameController.dispose(); _emailController.dispose(); super.dispose(); }

  Future<void> _loadPhoto() async {
    if (_user == null) return;
    try {
      final doc = await _firestore.collection('users').doc(_user!.uid).get();
      if (doc.exists && doc.data()?['photoBase64'] != null)
        setState(() => _photoBase64 = doc.data()!['photoBase64']);
    } catch (_) {}
  }

  void _showImageSourceDialog(AppDynamic t, AppLocalizations l) {
    showModalBottomSheet(context: context, backgroundColor: Colors.transparent,
        builder: (ctx) => Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(color: t.card,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24))),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Container(width: 40, height: 4,
                  decoration: BoxDecoration(color: t.divider,
                      borderRadius: BorderRadius.circular(2))),
              const SizedBox(height: 20),
              Text(l.changePhoto, style: TextStyle(fontSize: 18,
                  fontWeight: FontWeight.w800, color: t.text)),
              const SizedBox(height: 24),
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                _sourceOption(icon: Icons.camera_alt_rounded, label: 'Caméra',
                    color: AppColors.primary, t: t,
                    onTap: () { Navigator.pop(ctx); _pickImage(ImageSource.camera); }),
                _sourceOption(icon: Icons.photo_library_rounded, label: 'Galerie',
                    color: AppColors.yellow, t: t,
                    onTap: () { Navigator.pop(ctx); _pickImage(ImageSource.gallery); }),
                if (_photoBase64 != null)
                  _sourceOption(icon: Icons.delete_rounded, label: l.delete,
                      color: AppColors.coral, t: t,
                      onTap: () { Navigator.pop(ctx); _removePhoto(); }),
              ]),
              const SizedBox(height: 24),
            ])));
  }

  Widget _sourceOption({required IconData icon, required String label,
    required Color color, required AppDynamic t, required VoidCallback onTap}) =>
      GestureDetector(onTap: onTap, child: Column(children: [
        Container(width: 64, height: 64,
            decoration: BoxDecoration(color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(18)),
            child: Icon(icon, color: color, size: 32)),
        const SizedBox(height: 8),
        Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600,
            color: color == AppColors.coral ? AppColors.coral : t.text)),
      ]));

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: source, imageQuality: 50,
        maxWidth: 300, maxHeight: 300);
    if (picked == null) return;
    setState(() => _isUploadingPhoto = true);
    try {
      final bytes = await File(picked.path).readAsBytes();
      final base64String = base64Encode(bytes);
      await _firestore.collection('users').doc(_user!.uid).set({
        'photoBase64': base64String, 'displayName': _userName,
        'email': _userEmail, 'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      setState(() { _photoBase64 = base64String; _isUploadingPhoto = false; });
      _showMsg(AppLocalizations.of(context)!.photoUpdated);
    } catch (e) {
      setState(() => _isUploadingPhoto = false);
      _showMsg(AppLocalizations.of(context)!.errorUpdate, isError: true);
    }
  }

  Future<void> _removePhoto() async {
    setState(() => _isUploadingPhoto = true);
    try {
      await _firestore.collection('users').doc(_user!.uid)
          .update({'photoBase64': FieldValue.delete()});
      setState(() { _photoBase64 = null; _isUploadingPhoto = false; });
      _showMsg(AppLocalizations.of(context)!.photoDeleted);
    } catch (e) {
      setState(() => _isUploadingPhoto = false);
      _showMsg(AppLocalizations.of(context)!.errorUpdate, isError: true);
    }
  }

  Future<void> _saveProfile(AppLocalizations l) async {
    if (_nameController.text.trim().isEmpty) {
      _showMsg(l.errorEmpty, isError: true); return;
    }
    setState(() => _isSaving = true);
    try {
      await _user?.updateDisplayName(_nameController.text.trim());
      await _firestore.collection('users').doc(_user!.uid).set({
        'displayName': _nameController.text.trim(), 'email': _userEmail,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      await _user?.reload();
      _user = FirebaseAuth.instance.currentUser;
      setState(() { _isEditing = false; _isSaving = false; });
      _showMsg(l.profileUpdated);
    } catch (e) {
      setState(() => _isSaving = false);
      _showMsg(l.errorUpdate, isError: true);
    }
  }

  Future<void> _sendResetPassword(AppLocalizations l) async {
    setState(() => _isLoading = true);
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: _userEmail);
      _showMsg(l.emailSent);
    } catch (e) { _showMsg(l.errorUpdate, isError: true); }
    setState(() => _isLoading = false);
  }

  void _showDeleteDialog(AppLocalizations l) {
    showDialog(context: context, builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(l.deleteAccount, style: const TextStyle(
            fontWeight: FontWeight.bold, color: AppColors.coral)),
        content: Text(l.deleteAccountConfirm),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx),
              child: Text(l.cancel, style: const TextStyle(color: Colors.grey))),
          ElevatedButton(
              onPressed: () async {
                Navigator.pop(ctx);
                try {
                  await _firestore.collection('users').doc(_user!.uid).delete();
                  await _user?.delete();
                  Navigator.pushNamedAndRemoveUntil(context, '/login', (r) => false);
                } catch (e) {
                  _showMsg(l.errorUpdate, isError: true);
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.coral,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              child: Text(l.delete, style: const TextStyle(color: Colors.white))),
        ]));
  }

  void _showMsg(String msg, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(msg),
        backgroundColor: isError ? AppColors.coral : AppColors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16)));
  }

  Widget _buildAvatar(AppDynamic t, AppLocalizations l) {
    return GestureDetector(
        onTap: () => _showImageSourceDialog(t, l),
        child: Stack(alignment: Alignment.center, children: [
          Container(width: 110, height: 110,
              decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white,
                  border: Border.all(color: AppColors.yellow, width: 4),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2),
                      blurRadius: 16, offset: const Offset(0, 6))]),
              child: ClipOval(child: _isUploadingPhoto
                  ? const Center(child: CircularProgressIndicator(
                  color: AppColors.primary, strokeWidth: 2.5))
                  : _photoBase64 != null
                  ? Image.memory(base64Decode(_photoBase64!), fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => _avatarInitial())
                  : _avatarInitial())),
          Positioned(bottom: 6, right: 6,
              child: Container(width: 20, height: 20,
                  decoration: BoxDecoration(color: AppColors.green, shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3)))),
          Positioned(bottom: 0, right: 0,
              child: Container(width: 32, height: 32,
                  decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2)),
                  child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 16))),
        ]));
  }

  Widget _avatarInitial() => Center(child: Text(_initial, style: const TextStyle(
      fontSize: 42, fontWeight: FontWeight.w900, color: AppColors.primary)));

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
        title: Text(l.profileTitle, style: const TextStyle(
            color: Colors.white, fontWeight: FontWeight.w700)),
        centerTitle: true,
        actions: [TextButton(
            onPressed: () => setState(() {
              if (_isEditing) { _nameController.text = _userName; _emailController.text = _userEmail; }
              _isEditing = !_isEditing;
            }),
            child: Text(_isEditing ? l.cancel : l.edit, style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)))],
      ),

      body: SingleChildScrollView(child: Column(children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.only(top: 30, bottom: 36, left: 24, right: 24),
          decoration: const BoxDecoration(gradient: AppColors.mainGradient,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(36))),
          child: Stack(children: [
            Positioned(top: -20, right: -20, child: _bubble(120, 0.08)),
            Positioned(bottom: 0, left: -30, child: _bubble(90, 0.06)),
            Column(children: [
              _buildAvatar(t, l),
              const SizedBox(height: 8),
              Text(l.changePhoto, style: const TextStyle(fontSize: 11, color: Colors.white60)),
              const SizedBox(height: 12),
              Text(_userName, style: const TextStyle(fontSize: 22,
                  fontWeight: FontWeight.w900, color: Colors.white)),
              const SizedBox(height: 6),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Icon(Icons.email_outlined, color: Colors.white60, size: 14),
                const SizedBox(width: 6),
                Text(_userEmail, style: const TextStyle(fontSize: 13, color: Colors.white70)),
              ]),
              const SizedBox(height: 20),
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                _statCard('12', l.home,        Icons.menu_book_rounded),
                _statCard('48', 'Vidéos',      Icons.play_circle_rounded),
                _statCard('5 ⭐', 'Niveau',    Icons.emoji_events_rounded),
              ]),
            ]),
          ]),
        ),

        const SizedBox(height: 20),

        Padding(padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

              _sectionTitle(l.editProfile, Icons.person_outline_rounded, t),
              const SizedBox(height: 12),
              Container(decoration: _cardDecoration(t), child: Column(children: [
                _ProfileField(icon: Icons.person_rounded, label: l.firstName,
                    controller: _nameController, isEditing: _isEditing,
                    color: AppColors.primary, t: t),
                _divider(t),
                _ProfileField(icon: Icons.email_rounded, label: l.email,
                    controller: _emailController, isEditing: false,
                    color: AppColors.primary, t: t, suffix: _verifiedBadge(l)),
                _divider(t),
                _InfoRow(icon: Icons.fingerprint_rounded, label: 'UID',
                    value: '${(_user?.uid ?? '').substring(0, 12)}...',
                    color: AppColors.purple, t: t),
              ])),

              if (_isEditing) ...[
                const SizedBox(height: 14),
                SizedBox(width: double.infinity, height: 52,
                    child: ElevatedButton.icon(
                      onPressed: _isSaving ? null : () => _saveProfile(l),
                      icon: _isSaving
                          ? const SizedBox(width: 18, height: 18,
                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                          : const Icon(Icons.save_rounded, color: Colors.white),
                      label: Text(_isSaving ? l.saving : l.save,
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                      style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                    )),
              ],

              const SizedBox(height: 24),
              _sectionTitle(l.security, Icons.security_rounded, t),
              const SizedBox(height: 12),
              Container(decoration: _cardDecoration(t), child: Column(children: [
                _ActionTile(icon: Icons.lock_reset_rounded, label: l.resetPassword,
                    subtitle: l.resetPasswordSubtitle, color: AppColors.yellow,
                    isLoading: _isLoading, t: t, onTap: () => _sendResetPassword(l)),
                _divider(t),
                _ActionTile(icon: Icons.logout_rounded, label: l.disconnect,
                    subtitle: l.disconnectSubtitle, color: AppColors.coral, t: t,
                    onTap: () async {
                      await FirebaseAuth.instance.signOut();
                      Navigator.pushNamedAndRemoveUntil(context, '/login', (r) => false);
                    }),
              ])),

              const SizedBox(height: 24),
              _sectionTitle(l.dangerZone, Icons.warning_amber_rounded, t, color: AppColors.coral),
              const SizedBox(height: 12),
              Container(
                  decoration: BoxDecoration(color: t.card,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.coral.withOpacity(0.25)),
                      boxShadow: [BoxShadow(color: AppColors.coral.withOpacity(0.07),
                          blurRadius: 10, offset: const Offset(0, 3))]),
                  child: _ActionTile(icon: Icons.delete_forever_rounded,
                      label: l.deleteAccount, subtitle: l.deleteAccountSubtitle,
                      color: AppColors.coral, t: t, onTap: () => _showDeleteDialog(l))),

              const SizedBox(height: 40),
            ])),
      ])),
    );
  }

  Widget _bubble(double size, double opacity) => Container(width: size, height: size,
      decoration: BoxDecoration(shape: BoxShape.circle,
          color: Colors.white.withOpacity(opacity)));
  Widget _statCard(String value, String label, IconData icon) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.18),
          borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white24)),
      child: Column(children: [
        Icon(icon, color: Colors.white70, size: 18), const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white)),
        Text(label, style: const TextStyle(fontSize: 10, color: Colors.white70, fontWeight: FontWeight.w500)),
      ]));
  Widget _sectionTitle(String title, IconData icon, AppDynamic t, {Color color = AppColors.primary}) =>
      Row(children: [
        Icon(icon, size: 18, color: color), const SizedBox(width: 8),
        Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700,
            color: color, letterSpacing: 0.3))]);
  BoxDecoration _cardDecoration(AppDynamic t) => BoxDecoration(color: t.card,
      borderRadius: BorderRadius.circular(18),
      boxShadow: [BoxShadow(color: t.shadow, blurRadius: 10, offset: const Offset(0, 3))]);
  Widget _divider(AppDynamic t) => Divider(height: 1, color: t.divider, indent: 16, endIndent: 16);
  Widget _verifiedBadge(AppLocalizations l) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: AppColors.green.withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
      child: Text(l.verified, style: const TextStyle(fontSize: 10, color: AppColors.green, fontWeight: FontWeight.w700)));
}

class _ProfileField extends StatelessWidget {
  final IconData icon; final String label;
  final TextEditingController controller;
  final bool isEditing; final Color color;
  final AppDynamic t; final Widget? suffix;
  const _ProfileField({required this.icon, required this.label, required this.controller,
    required this.isEditing, required this.color, required this.t, this.suffix});
  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(children: [
        Container(width: 38, height: 38,
            decoration: BoxDecoration(color: color.withOpacity(0.10), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: color, size: 20)),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: TextStyle(fontSize: 11, color: t.subText, fontWeight: FontWeight.w500)),
          const SizedBox(height: 3),
          isEditing ? TextField(controller: controller,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: t.text),
              decoration: InputDecoration(isDense: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: 6),
                  border: UnderlineInputBorder(borderSide: BorderSide(color: color, width: 2)),
                  focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: color, width: 2)),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: t.border))))
              : Text(controller.text, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: t.text)),
        ])),
        if (suffix != null) suffix!,
      ]));
}

class _InfoRow extends StatelessWidget {
  final IconData icon; final String label, value; final Color color; final AppDynamic t;
  const _InfoRow({required this.icon, required this.label, required this.value,
    required this.color, required this.t});
  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(children: [
        Container(width: 38, height: 38,
            decoration: BoxDecoration(color: color.withOpacity(0.10), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: color, size: 20)),
        const SizedBox(width: 14),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: TextStyle(fontSize: 11, color: t.subText, fontWeight: FontWeight.w500)),
          const SizedBox(height: 3),
          Text(value, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: t.subText, letterSpacing: 0.5)),
        ]),
      ]));
}

class _ActionTile extends StatelessWidget {
  final IconData icon; final String label, subtitle; final Color color;
  final VoidCallback onTap; final bool isLoading; final AppDynamic t;
  const _ActionTile({required this.icon, required this.label, required this.subtitle,
    required this.color, required this.onTap, required this.t, this.isLoading = false});
  @override
  Widget build(BuildContext context) => ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      leading: Container(width: 42, height: 42,
          decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(12)),
          child: isLoading
              ? Padding(padding: const EdgeInsets.all(10),
              child: CircularProgressIndicator(color: color, strokeWidth: 2))
              : Icon(icon, color: color, size: 22)),
      title: Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: t.text)),
      subtitle: Text(subtitle, style: TextStyle(fontSize: 12, color: t.subText)),
      trailing: Icon(Icons.chevron_right_rounded, color: t.subText, size: 20));
}