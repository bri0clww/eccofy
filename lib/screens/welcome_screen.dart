import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';
import '../services/auth_service.dart';
import 'register_screen.dart';
import 'login_screen.dart';
import 'home_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  final AuthService _auth = AuthService();
  bool _googleLoading = false;

  late AnimationController _iconCtrl;
  late AnimationController _contentCtrl;
  late AnimationController _btnsCtrl;

  late Animation<double> _iconScale;
  late Animation<double> _iconOpacity;
  late Animation<Offset> _contentSlide;
  late Animation<double> _contentOpacity;
  late Animation<Offset> _btnsSlide;
  late Animation<double> _btnsOpacity;

  @override
  void initState() {
    super.initState();

    _iconCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 700));
    _contentCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _btnsCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));

    _iconScale = Tween<double>(begin: 0.5, end: 1.0).animate(
        CurvedAnimation(parent: _iconCtrl, curve: Curves.elasticOut));
    _iconOpacity = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
            parent: _iconCtrl,
            curve: const Interval(0, 0.4, curve: Curves.easeIn)));

    _contentSlide =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
            .animate(CurvedAnimation(
                parent: _contentCtrl, curve: Curves.easeOutCubic));
    _contentOpacity = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _contentCtrl, curve: Curves.easeIn));

    _btnsSlide =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
            CurvedAnimation(parent: _btnsCtrl, curve: Curves.easeOutCubic));
    _btnsOpacity = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _btnsCtrl, curve: Curves.easeIn));

    _animate();
  }

  Future<void> _animate() async {
    _iconCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 300));
    _contentCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 250));
    _btnsCtrl.forward();
  }

  @override
  void dispose() {
    _iconCtrl.dispose();
    _contentCtrl.dispose();
    _btnsCtrl.dispose();
    super.dispose();
  }

  Future<void> _signInWithGoogle() async {
    setState(() => _googleLoading = true);
    final account = await _auth.signInWithGoogle();
    if (!mounted) return;
    setState(() => _googleLoading = false);
    if (account != null) {
      Navigator.of(context).pushReplacement(
        _fadeRoute(const HomeScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo iniciar sesión con Google'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  PageRoute _fadeRoute(Widget page) => PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, __, ___) => page,
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Icon
              ScaleTransition(
                scale: _iconScale,
                child: FadeTransition(
                  opacity: _iconOpacity,
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: AppColors.impactGradient,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.green.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.recycling_rounded,
                        color: Colors.white, size: 44),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // Title + subtitle + impact card
              SlideTransition(
                position: _contentSlide,
                child: FadeTransition(
                  opacity: _contentOpacity,
                  child: Column(
                    children: [
                      const Text(
                        'Bienvenido',
                        style: TextStyle(
                          color: AppColors.text,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Únete a la comunidad que está\ncambiando el mundo, un residuo a la vez.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.textLight,
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Impact counter card
                      _ImpactCard(),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 36),

              // Buttons
              SlideTransition(
                position: _btnsSlide,
                child: FadeTransition(
                  opacity: _btnsOpacity,
                  child: Column(
                    children: [
                      EcoButton(
                        label: 'Iniciar sesión',
                        onPressed: () => Navigator.of(context)
                            .push(_fadeRoute(const LoginScreen())),
                      ),
                      const SizedBox(height: 12),
                      EcoButton(
                        label: 'Registrarse',
                        outline: true,
                        onPressed: () => Navigator.of(context)
                            .push(_fadeRoute(const RegisterScreen())),
                      ),
                      const SizedBox(height: 20),

                      // Divider
                      Row(children: [
                        const Expanded(
                            child: Divider(color: AppColors.inputBorder)),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text('o',
                              style: TextStyle(
                                  color: AppColors.textLight, fontSize: 13)),
                        ),
                        const Expanded(
                            child: Divider(color: AppColors.inputBorder)),
                      ]),

                      const SizedBox(height: 16),

                      GoogleSignInButton(
                        isLoading: _googleLoading,
                        onPressed: _signInWithGoogle,
                      ),

                      const SizedBox(height: 20),

                      TextButton(
                        onPressed: () => Navigator.of(context)
                            .pushReplacement(_fadeRoute(const HomeScreen())),
                        child: const Text(
                          'Continuar como invitado',
                          style: TextStyle(
                              color: AppColors.textLight, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ImpactCard extends StatefulWidget {
  @override
  State<_ImpactCard> createState() => _ImpactCardState();
}

class _ImpactCardState extends State<_ImpactCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _count;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1500));
    _count = Tween<double>(begin: 0, end: 2340).animate(
        CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.blueLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.shadow),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Esta semana',
                    style: TextStyle(
                        color: AppColors.textLight, fontSize: 12)),
                const SizedBox(height: 4),
                AnimatedBuilder(
                  animation: _count,
                  builder: (_, __) => Text(
                    '+${_count.value.toInt().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')} kg',
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                const Text('reciclados en tu ciudad',
                    style: TextStyle(
                        color: AppColors.textLight, fontSize: 12)),
              ],
            ),
          ),
          const Text('🌍', style: TextStyle(fontSize: 32)),
        ],
      ),
    );
  }
}
