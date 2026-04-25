import 'package:flutter/material.dart';
import '/theme/app_theme.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _fadeAnim  = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _scaleAnim = Tween<double>(begin: 0.80, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Column(
          children: [

            // ── Zone logo 65% ──────────────────────────────────────────
            Expanded(
              flex: 65,
              child: ScaleTransition(
                scale: _scaleAnim,
                child: FadeTransition(
                  opacity: _fadeAnim,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [

                      // Bulles décoratives
                      Positioned(top: -40, right: -40, child: _bubble(160, 0.08)),
                      Positioned(top: 60,  left: -30,  child: _bubble(100, 0.06)),
                      Positioned(bottom: 30, right: 20, child: _bubble(70, 0.07)),

                      // Icônes flottants
                      Positioned(top: 18,  left:  size.width * 0.04, child: _icon(Icons.airplanemode_active, AppColors.white,    28)),
                      Positioned(top: 55,  left:  size.width * 0.04, child: _icon(Icons.star_rounded,        AppColors.yellow,   22)),
                      Positioned(top: 120, left:  size.width * 0.05, child: _icon(Icons.calculate_rounded,   Colors.white70,     20)),
                      Positioned(top: 10,  right: size.width * 0.05, child: _icon(Icons.cloud_rounded,       Colors.white70,     26)),
                      Positioned(top: 55,  right: size.width * 0.04, child: _icon(Icons.eco_rounded,         AppColors.green,    22)),
                      Positioned(top: 105, right: size.width * 0.06, child: _icon(Icons.music_note_rounded,  AppColors.coral,    20)),
                      Positioned(top: 30,  right: size.width * 0.28, child: _icon(Icons.science_rounded,     const Color(0xFFCE93D8), 20)),
                      Positioned(
                        top: 85, left: size.width * 0.18,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.9),
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: Text('E=mc²',
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800,
                                  color: AppColors.textDark)),
                        ),
                      ),
                      Positioned(top: 22, right: size.width * 0.30,
                          child: Text('1 2 3', style: TextStyle(fontSize: 14,
                              fontWeight: FontWeight.w800, color: Colors.white.withOpacity(0.75)))),
                      Positioned(top: 135, left: size.width * 0.08,
                          child: Text('?', style: TextStyle(fontSize: 24,
                              fontWeight: FontWeight.w900, color: Colors.white.withOpacity(0.7)))),

                      // ── Logo ──
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 130,
                            height: 130,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(35),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.20),
                                  blurRadius: 25,
                                  offset: const Offset(0, 10),
                                ),
                                BoxShadow(
                                  color: AppColors.primary.withOpacity(0.25),
                                  blurRadius: 40,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.auto_stories,
                              size: 80,
                              color: AppColors.primary,
                            ),
                          ),

                          const SizedBox(height: 22),

                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text('Kid',
                                  style: TextStyle(fontSize: 40,
                                      fontWeight: FontWeight.w900,
                                      color: AppColors.white,
                                      letterSpacing: 1.5, height: 1)),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                                decoration: BoxDecoration(
                                  color: AppColors.yellow,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [BoxShadow(
                                      color: AppColors.yellow.withOpacity(0.5),
                                      blurRadius: 12, offset: const Offset(0, 4))],
                                ),
                                child: const Text('Learn',
                                    style: TextStyle(fontSize: 40,
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xFF37474F),
                                        letterSpacing: 1.5, height: 1)),
                              ),
                            ],
                          ),

                          const SizedBox(height: 10),

                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(width: 32, height: 2,
                                  decoration: BoxDecoration(color: Colors.white38,
                                      borderRadius: BorderRadius.circular(2))),
                              const SizedBox(width: 10),
                              const Text('Smart learning for kids',
                                  style: TextStyle(fontSize: 13, color: Colors.white70,
                                      letterSpacing: 1.8, fontWeight: FontWeight.w500)),
                              const SizedBox(width: 10),
                              Container(width: 32, height: 2,
                                  decoration: BoxDecoration(color: Colors.white38,
                                      borderRadius: BorderRadius.circular(2))),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ── Zone texte + bouton 35% ──────────────────────────────────
            Expanded(
              flex: 35,
              child: FadeTransition(
                opacity: _fadeAnim,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Know About',
                          style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800,
                              color: AppColors.white, height: 1.2),
                          textAlign: TextAlign.center),
                      const Text('Your New Lessons',
                          style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800,
                              color: AppColors.white, height: 1.2),
                          textAlign: TextAlign.center),

                      const SizedBox(height: 18),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _dot(AppColors.yellow, 22, 8),
                          const SizedBox(width: 8),
                          _dot(Colors.white38, 10, 8),
                          const SizedBox(width: 8),
                          _dot(Colors.white38, 10, 8),
                        ],
                      ),

                      const SizedBox(height: 26),

                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: () => Navigator.pushReplacementNamed(
                              context, '/register'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.yellow,
                            foregroundColor: const Color(0xFF37474F),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                          ),
                          child: const Text('Get Started',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800,
                                  letterSpacing: 0.5)),
                        ),
                      ),

                      const SizedBox(height: 14),

                      GestureDetector(
                        onTap: () => Navigator.pushReplacementNamed(
                            context, '/login'),
                        child: const Text("J'ai déjà un compte",
                            style: TextStyle(color: Colors.white70, fontSize: 13,
                                decoration: TextDecoration.underline,
                                decorationColor: Colors.white70)),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _icon(IconData icon, Color color, double size) =>
      Icon(icon, color: color, size: size);

  Widget _bubble(double size, double opacity) => Container(
    width: size, height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.white.withOpacity(opacity),
    ),
  );

  Widget _dot(Color color, double width, double height) => Container(
    width: width, height: height,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(4),
    ),
  );
}