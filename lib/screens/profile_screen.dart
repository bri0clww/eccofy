import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';
import 'splash_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with TickerProviderStateMixin {
  late AnimationController _avatarCtrl;
  late AnimationController _statsCtrl;
  late AnimationController _progressCtrl;

  late Animation<double> _avatarScale;
  late Animation<double> _progressWidth;
  late List<Animation<double>> _statsCount;

  @override
  void initState() {
    super.initState();

    _avatarCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 700));
    _statsCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200));
    _progressCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1000));

    _avatarScale = Tween<double>(begin: 0.5, end: 1.0).animate(
        CurvedAnimation(parent: _avatarCtrl, curve: Curves.elasticOut));

    _progressWidth = Tween<double>(begin: 0, end: 0.58).animate(
        CurvedAnimation(parent: _progressCtrl, curve: Curves.easeOutCubic));

    _statsCount = [
      Tween<double>(begin: 0, end: 48).animate(CurvedAnimation(
          parent: _statsCtrl,
          curve: const Interval(0, 0.7, curve: Curves.easeOutCubic))),
      Tween<double>(begin: 0, end: 1240).animate(CurvedAnimation(
          parent: _statsCtrl,
          curve: const Interval(0.1, 0.8, curve: Curves.easeOutCubic))),
      Tween<double>(begin: 0, end: 12).animate(CurvedAnimation(
          parent: _statsCtrl,
          curve: const Interval(0.2, 0.9, curve: Curves.easeOutCubic))),
    ];

    _animate();
  }

  Future<void> _animate() async {
    _avatarCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 300));
    _statsCtrl.forward();
    _progressCtrl.forward();
  }

  @override
  void dispose() {
    _avatarCtrl.dispose();
    _statsCtrl.dispose();
    _progressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar:
          EcoBottomNav(currentIndex: 4, onTap: (_) => Navigator.of(context).pop()),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Mi perfil',
                        style: TextStyle(
                          color: AppColors.text,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        )),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: AppColors.blueLight,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.settings_outlined,
                            color: AppColors.button, size: 20),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Avatar section
              ScaleTransition(
                scale: _avatarScale,
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        gradient: AppColors.impactGradient,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.green.withOpacity(0.3),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text('SM',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 26,
                            )),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text('Sofía Méndez',
                        style: TextStyle(
                          color: AppColors.text,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        )),
                    const SizedBox(height: 4),
                    Text('sofia.m@correo.com',
                        style: TextStyle(
                            color: AppColors.textLight, fontSize: 13)),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        gradient: AppColors.impactGradient,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text('Eco Guardián · Nivel 4',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          )),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Stats
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      vertical: 18, horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.shadow.withOpacity(0.8),
                        blurRadius: 14,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatItem(
                          anim: _statsCount[0],
                          suffix: ' kg',
                          label: 'Reciclado',
                          icon: Icons.eco_rounded,
                          color: AppColors.green),
                      _Divider(),
                      _StatItem(
                          anim: _statsCount[1],
                          suffix: '',
                          label: 'Puntos',
                          icon: Icons.stars_rounded,
                          color: AppColors.blue),
                      _Divider(),
                      _StatItem(
                          anim: _statsCount[2],
                          suffix: '',
                          label: 'Insignias',
                          icon: Icons.emoji_events_rounded,
                          color: const Color(0xFFE59866)),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Progress bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.shadow.withOpacity(0.6),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('PROGRESO AL SIGUIENTE NIVEL',
                          style: TextStyle(
                            color: AppColors.textLight,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.8,
                          )),
                      const SizedBox(height: 10),
                      LayoutBuilder(
                        builder: (_, constraints) {
                          return AnimatedBuilder(
                            animation: _progressWidth,
                            builder: (_, __) {
                              return Stack(
                                children: [
                                  Container(
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: AppColors.blueLight,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                  Container(
                                    height: 8,
                                    width: constraints.maxWidth *
                                        _progressWidth.value,
                                    decoration: BoxDecoration(
                                      gradient: AppColors.impactGradient,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      ),
                      const SizedBox(height: 8),
                      Text('360 puntos para Eco Maestro',
                          style: TextStyle(
                              color: AppColors.textLight, fontSize: 12)),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Rewards
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.shadow.withOpacity(0.6),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.greenLight,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.emoji_events_rounded,
                              color: AppColors.button, size: 22),
                        ),
                        const SizedBox(width: 12),
                        const Text('Mis recompensas',
                            style: TextStyle(
                              color: AppColors.text,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            )),
                        const Spacer(),
                        const Icon(Icons.chevron_right,
                            color: AppColors.textLight),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Sign out
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: EcoButton(
                  label: 'Cerrar sesión',
                  outline: true,
                  onPressed: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      PageRouteBuilder(
                        transitionDuration:
                            const Duration(milliseconds: 400),
                        pageBuilder: (_, __, ___) => const SplashScreen(),
                        transitionsBuilder: (_, a, __, child) =>
                            FadeTransition(opacity: a, child: child),
                      ),
                      (_) => false,
                    );
                  },
                ),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final Animation<double> anim;
  final String suffix;
  final String label;
  final IconData icon;
  final Color color;

  const _StatItem({
    required this.anim,
    required this.suffix,
    required this.label,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(height: 6),
        AnimatedBuilder(
          animation: anim,
          builder: (_, __) => Text(
            '${anim.value.toInt()}$suffix',
            style: const TextStyle(
              color: AppColors.text,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
        const SizedBox(height: 2),
        Text(label,
            style: const TextStyle(
                color: AppColors.textLight, fontSize: 11)),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
        width: 1, height: 40, color: AppColors.inputBorder);
  }
}
