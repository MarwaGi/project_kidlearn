import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '/theme/app_theme.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController    = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading       = false;
  bool _obscurePassword = true;

  // ── Connexion Firebase ──────────────────────────────────────────────────
  Future<void> _login() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      _showError('Veuillez remplir tous les champs !');
      return;
    }
    if (!_emailController.text.contains('@')) {
      _showError('Email invalide !');
      return;
    }

    setState(() => _isLoading = true);

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
      // StreamBuilder dans main.dart redirige automatiquement vers HomePage
      if (mounted) Navigator.pushReplacementNamed(context, '/home');

    } on FirebaseAuthException catch (e) {
      String message = 'Erreur de connexion';
      if (e.code == 'user-not-found') {
        message = 'Aucun compte trouvé avec cet email !';
      } else if (e.code == 'wrong-password') {
        message = 'Mot de passe incorrect !';
      } else if (e.code == 'invalid-email') {
        message = 'Email invalide !';
      } else if (e.code == 'too-many-requests') {
        message = 'Trop de tentatives, réessaie plus tard !';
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
    _emailController.dispose();
    _passwordController.dispose();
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
            Positioned(top: -50,   right: -50,  child: _bubble(200, 0.08)),
            Positioned(top: 80,    right: 30,   child: _bubble(80,  0.07)),
            Positioned(top: 160,   left: -40,   child: _bubble(140, 0.06)),
            Positioned(bottom: 200,right: -30,  child: _bubble(120, 0.07)),
            Positioned(bottom: 80, left: 20,    child: _bubble(60,  0.06)),
            Positioned(top: 60, left: 40,
                child: _dot(AppColors.yellow.withOpacity(0.6), 16)),
            Positioned(top: 220, right: 50,
                child: _dot(AppColors.coral.withOpacity(0.5), 12)),

            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 36),

                    // Logo
                    Container(
                      width: 100, height: 100,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [BoxShadow(
                            color: Colors.black.withOpacity(0.18),
                            blurRadius: 20, offset: const Offset(0, 8))],
                      ),
                      child: const Icon(Icons.auto_stories,
                          size: 58, color: AppColors.primary),
                    ),

                    const SizedBox(height: 16),

                    const Text('KidLearn',
                        style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900,
                            color: AppColors.white, letterSpacing: 1.5)),

                    const SizedBox(height: 4),

                    const Text('Connecte-toi pour continuer 🚀',
                        style: TextStyle(fontSize: 14, color: Colors.white70)),

                    const SizedBox(height: 28),

                    // Carte formulaire
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        color: AppColors.cardBg,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [BoxShadow(
                            color: Colors.black.withOpacity(0.10),
                            blurRadius: 20, offset: const Offset(0, 8))],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Connexion',
                              style: TextStyle(fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textDark)),
                          const SizedBox(height: 2),
                          const Text('Heureux de te revoir !',
                              style: TextStyle(fontSize: 12,
                                  color: AppColors.textGrey)),

                          const SizedBox(height: 18),

                          _field(controller: _emailController,
                              label: 'Email', icon: Icons.email_outlined,
                              keyboard: TextInputType.emailAddress),

                          const SizedBox(height: 14),

                          _passField(),

                          const SizedBox(height: 8),

                          Align(
                            alignment: Alignment.centerRight,
                            child: GestureDetector(
                              onTap: () {},
                              child: const Text('Mot de passe oublié ?',
                                  style: TextStyle(color: AppColors.primary,
                                      fontSize: 12, fontWeight: FontWeight.w600)),
                            ),
                          ),

                          const SizedBox(height: 20),

                          SizedBox(
                            width: double.infinity, height: 52,
                            child: ElevatedButton(
                              onPressed: _isLoading ? null : _login,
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
                                      color: AppColors.white, strokeWidth: 2.5))
                                  : const Text('Se connecter',
                                  style: TextStyle(fontSize: 16,
                                      fontWeight: FontWeight.w700)),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Pas de compte ? ',
                            style: TextStyle(color: Colors.white70, fontSize: 14)),
                        GestureDetector(
                          onTap: () => Navigator.pushReplacementNamed(
                              context, '/register'),
                          child: const Text("S'inscrire",
                              style: TextStyle(color: AppColors.white,
                                  fontWeight: FontWeight.bold, fontSize: 14,
                                  decoration: TextDecoration.underline,
                                  decorationColor: AppColors.white)),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),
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
      controller: controller,
      keyboardType: keyboard,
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

  Widget _passField() {
    return TextField(
      controller: _passwordController,
      obscureText: _obscurePassword,
      decoration: InputDecoration(
        labelText: 'Mot de passe',
        labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        prefixIcon: const Icon(Icons.lock_outlined,
            color: AppColors.primary, size: 20),
        suffixIcon: IconButton(
          icon: Icon(_obscurePassword
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
              color: Colors.grey, size: 20),
          onPressed: () =>
              setState(() => _obscurePassword = !_obscurePassword),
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