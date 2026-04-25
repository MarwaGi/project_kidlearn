import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '/theme/app_theme.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _nameController     = TextEditingController();
  final TextEditingController _emailController    = TextEditingController();
  final TextEditingController _ageController      = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController  = TextEditingController();

  bool   _isLoading       = false;
  bool   _obscurePassword = true;
  bool   _obscureConfirm  = true;
  String _selectedGender  = '';

  // ── Inscription Firebase ────────────────────────────────────────────────
  Future<void> _register() async {
    if (_nameController.text.isEmpty || _emailController.text.isEmpty ||
        _passwordController.text.isEmpty || _confirmController.text.isEmpty) {
      _showError('Veuillez remplir tous les champs !');
      return;
    }
    if (!_emailController.text.contains('@')) {
      _showError('Email invalide !');
      return;
    }
    if (_passwordController.text != _confirmController.text) {
      _showError('Les mots de passe ne correspondent pas !');
      return;
    }
    if (_passwordController.text.length < 6) {
      _showError('Le mot de passe doit contenir au moins 6 caractères !');
      return;
    }
    if (_selectedGender.isEmpty) {
      _showError('Veuillez sélectionner votre genre !');
      return;
    }

    setState(() => _isLoading = true);

    try {
      // Création du compte Firebase
      final userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      // Sauvegarde du displayName
      await userCredential.user?.updateDisplayName(
          _nameController.text.trim());

      if (mounted) Navigator.pushReplacementNamed(context, '/home');

    } on FirebaseAuthException catch (e) {
      String message = 'Erreur d\'inscription';
      if (e.code == 'email-already-in-use') {
        message = 'Cet email est déjà utilisé !';
      } else if (e.code == 'weak-password') {
        message = 'Mot de passe trop faible !';
      } else if (e.code == 'invalid-email') {
        message = 'Email invalide !';
      }
      _showError(message);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(message),
      backgroundColor: AppColors.coral,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ));
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _ageController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.mainGradient),
        child: Stack(
          children: [
            // Bulles décoratives
            Positioned(top: -50,    right: -50,  child: _bubble(200, 0.08)),
            Positioned(top: 80,     right: 30,   child: _bubble(80,  0.07)),
            Positioned(top: 160,    left: -40,   child: _bubble(140, 0.06)),
            Positioned(bottom: 150, right: -30,  child: _bubble(120, 0.07)),
            Positioned(bottom: 60,  left: 20,    child: _bubble(60,  0.06)),
            Positioned(top: 55, left: 40,
                child: _dot(AppColors.yellow.withOpacity(0.6), 16)),
            Positioned(top: 230, right: 45,
                child: _dot(AppColors.coral.withOpacity(0.5), 12)),

            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 20),

                    // Bouton retour
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.arrow_back,
                              color: AppColors.white, size: 22),
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Logo
                    Container(
                      width: 80, height: 80,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: [BoxShadow(
                            color: Colors.black.withOpacity(0.18),
                            blurRadius: 16, offset: const Offset(0, 6))],
                      ),
                      child: const Icon(Icons.auto_stories,
                          size: 46, color: AppColors.primary),
                    ),

                    const SizedBox(height: 12),

                    const Text('Créer un compte',
                        style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900,
                            color: AppColors.white)),

                    const SizedBox(height: 4),

                    const Text('Rejoins KidLearn ! 🎉',
                        style: TextStyle(fontSize: 14, color: Colors.white70)),

                    const SizedBox(height: 20),

                    // Carte formulaire
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.cardBg,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [BoxShadow(
                            color: Colors.black.withOpacity(0.10),
                            blurRadius: 20, offset: const Offset(0, 8))],
                      ),
                      child: Column(
                        children: [
                          _field(controller: _nameController,
                              label: 'Prénom', icon: Icons.person_outlined),
                          const SizedBox(height: 12),
                          _field(controller: _emailController,
                              label: 'Email', icon: Icons.email_outlined,
                              keyboard: TextInputType.emailAddress),
                          const SizedBox(height: 12),
                          _field(controller: _ageController,
                              label: 'Âge', icon: Icons.cake_outlined,
                              keyboard: TextInputType.number),
                          const SizedBox(height: 12),
                          _passField(controller: _passwordController,
                              label: 'Mot de passe',
                              obscure: _obscurePassword,
                              onToggle: () => setState(
                                      () => _obscurePassword = !_obscurePassword)),
                          const SizedBox(height: 12),
                          _passField(controller: _confirmController,
                              label: 'Confirmer le mot de passe',
                              obscure: _obscureConfirm,
                              onToggle: () => setState(
                                      () => _obscureConfirm = !_obscureConfirm)),
                          const SizedBox(height: 14),

                          // Genre
                          Row(children: [
                            Expanded(child: _GenderBtn(
                              label: 'Garçon', icon: Icons.male_rounded,
                              selected: _selectedGender == 'male',
                              color: AppColors.primary,
                              onTap: () => setState(
                                      () => _selectedGender = 'male'),
                            )),
                            const SizedBox(width: 12),
                            Expanded(child: _GenderBtn(
                              label: 'Fille', icon: Icons.female_rounded,
                              selected: _selectedGender == 'female',
                              color: AppColors.coral,
                              onTap: () => setState(
                                      () => _selectedGender = 'female'),
                            )),
                          ]),

                          const SizedBox(height: 20),

                          SizedBox(
                            width: double.infinity, height: 52,
                            child: ElevatedButton(
                              onPressed: _isLoading ? null : _register,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: AppColors.white,
                                elevation: 4,
                                shadowColor: AppColors.primary.withOpacity(0.4),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14)),
                              ),
                              child: _isLoading
                                  ? const SizedBox(width: 22, height: 22,
                                  child: CircularProgressIndicator(
                                      color: AppColors.white,
                                      strokeWidth: 2.5))
                                  : const Text("S'inscrire",
                                  style: TextStyle(fontSize: 16,
                                      fontWeight: FontWeight.w700)),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Déjà un compte ? ',
                            style: TextStyle(color: Colors.white70, fontSize: 14)),
                        GestureDetector(
                          onTap: () => Navigator.pushReplacementNamed(
                              context, '/login'),
                          child: const Text('Se connecter',
                              style: TextStyle(color: AppColors.white,
                                  fontWeight: FontWeight.bold, fontSize: 14,
                                  decoration: TextDecoration.underline,
                                  decorationColor: AppColors.white)),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field({required TextEditingController controller,
    required String label, required IconData icon,
    TextInputType keyboard = TextInputType.text}) {
    return TextField(
      controller: controller, keyboardType: keyboard,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        prefixIcon: Icon(icon, color: AppColors.primary, size: 20),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.primary, width: 2)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
    );
  }

  Widget _passField({required TextEditingController controller,
    required String label, required bool obscure,
    required VoidCallback onToggle}) {
    return TextField(
      controller: controller, obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        prefixIcon: const Icon(Icons.lock_outlined,
            color: AppColors.primary, size: 20),
        suffixIcon: IconButton(
          icon: Icon(obscure
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
              color: Colors.grey, size: 20),
          onPressed: onToggle,
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.primary, width: 2)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
    );
  }

  Widget _bubble(double size, double opacity) => Container(
      width: size, height: size,
      decoration: BoxDecoration(shape: BoxShape.circle,
          color: Colors.white.withOpacity(opacity)));

  Widget _dot(Color color, double size) => Container(
      width: size, height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color));
}

// ── Bouton genre ──────────────────────────────────────────────────────────
class _GenderBtn extends StatelessWidget {
  final String label; final IconData icon;
  final bool selected; final Color color; final VoidCallback onTap;
  const _GenderBtn({required this.label, required this.icon,
    required this.selected, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 48,
        decoration: BoxDecoration(
          color: selected ? color : AppColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: selected ? color : Colors.grey.shade300, width: 1.5),
          boxShadow: selected ? [BoxShadow(color: color.withOpacity(0.3),
              blurRadius: 8, offset: const Offset(0, 3))] : [],
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(icon, color: selected ? AppColors.white : Colors.grey, size: 20),
          const SizedBox(width: 6),
          Text(label, style: TextStyle(
              color: selected ? AppColors.white : Colors.grey,
              fontWeight: FontWeight.w600, fontSize: 14)),
        ]),
      ),
    );
  }
}