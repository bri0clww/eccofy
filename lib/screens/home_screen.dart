import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';
import 'map_screen.dart';
import 'guide_screen.dart';
import 'report_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with TickerProviderStateMixin {
  int _navIndex = 0;

  late AnimationController _headerCtrl;
  late AnimationController _cardCtrl;
  late AnimationController _gridCtrl;

  late Animation<Offset> _headerSlide;
  late Animation<double> _headerOpacity;
  late Animation<double> _cardScale;
  late Animation<double> _cardOpacity;
  late List<Animation<double>> _gridFades;

  @override
  void initState() {
    super.initState();

    _headerCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _cardCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 700));
    _gridCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));

    _headerSlide =
        Tween<Offset>(begin: const Offset(0, -0.3), end: Offset.zero)
            .animate(CurvedAnimation(
                parent: _headerCtrl, curve: Curves.easeOutCubic));
    _headerOpacity = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _headerCtrl, curve: Curves.easeIn));

    _cardScale = Tween<double>(begin: 0.85, end: 1.0).animate(
        CurvedAnimation(parent: _cardCtrl, curve: Curves.easeOutBack));
    _cardOpacity = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _cardCtrl, curve: Curves.easeIn));

    _gridFades = List.generate(
      4,
      (i) => Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
        parent: _gridCtrl,
        curve: Interval(i * 0.18, 0.6 + i * 0.1, curve: Curves.easeIn),
      )),
    );

    _animate();
  }

  Future<void> _animate() async {
    _headerCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 200));
    _cardCtrl.forward();
    await Future.delayed(const Duration(milliseconds: 200));
    _gridCtrl.forward();
  }

  @override
  void dispose() {
    _headerCtrl.dispose();
    _cardCtrl.dispose();
    _gridCtrl.dispose();
    super.dispose();
  }

  void _onNavTap(int i) {
    if (i == _navIndex) return;
    setState(() => _navIndex = i);
    switch (i) {
      case 1:
        Navigator.of(context).push(_slideRoute(const MapScreen()));
        break;
      case 2:
        Navigator.of(context).push(_slideRoute(const GuideScreen()));
        break;
      case 3:
        Navigator.of(context).push(_slideRoute(const ReportScreen()));
        break;
      case 4:
        Navigator.of(context).push(_slideRoute(const ProfileScreen()));
        break;
    }
  }

  PageRoute _slideRoute(Widget page) => PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 350),
        pageBuilder: (_, __, ___) => page,
        transitionsBuilder: (_, anim, __, child) {
          return SlideTransition(
            position: Tween<Offset>(
                    begin: const Offset(1, 0), end: Offset.zero)
                .animate(
                    CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
            child: child,
          );
        },
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: EcoBottomNav(
        currentIndex: _navIndex,
        onTap: _onNavTap,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              SlideTransition(
                position: _headerSlide,
                child: FadeTransition(
                  opacity: _headerOpacity,
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Hola,',
                                style: TextStyle(
                                    color: AppColors.textLight,
                                    fontSize: 14)),
                            Row(
                              children: const [
                                Text(
                                  'Sofía',
                                  style: TextStyle(
                                    color: AppColors.text,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(width: 6),
                                Text('🌱', style: TextStyle(fontSize: 20)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      _NotificationBell(),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Impact card
              ScaleTransition(
                scale: _cardScale,
                child: FadeTransition(
                  opacity: _cardOpacity,
                  child: _ImpactCard(),
                ),
              ),

              const SizedBox(height: 28),

              // Functions header
              FadeTransition(
                opacity: _gridFades[0],
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Funciones',
                        style: TextStyle(
                          color: AppColors.text,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        )),
                    TextButton(
                      onPressed: () {},
                      child: const Text('Ver todo',
                          style: TextStyle(
                              color: AppColors.button, fontSize: 13)),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Functions grid
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.15,
                children: [
                  FadeTransition(
                    opacity: _gridFades[0],
                    child: _FunctionCard(
                      icon: Icons.map_rounded,
                      label: 'Centros &\ncontenedores',
                      color: AppColors.blue,
                      onTap: () =>
                          Navigator.of(context).push(_slideRoute(const MapScreen())),
                    ),
                  ),
                  FadeTransition(
                    opacity: _gridFades[1],
                    child: _FunctionCard(
                      icon: Icons.menu_book_rounded,
                      label: 'Guía\ninteractiva',
                      color: AppColors.green,
                      onTap: () =>
                          Navigator.of(context).push(_slideRoute(const GuideScreen())),
                    ),
                  ),
                  FadeTransition(
                    opacity: _gridFades[2],
                    child: _FunctionCard(
                      icon: Icons.report_problem_rounded,
                      label: 'Reportar\ncontenedor',
                      color: const Color(0xFFE59866),
                      onTap: () =>
                          Navigator.of(context).push(_slideRoute(const ReportScreen())),
                    ),
                  ),
                  FadeTransition(
                    opacity: _gridFades[3],
                    child: _FunctionCard(
                      icon: Icons.stars_rounded,
                      label: 'Mis puntos\nverdes',
                      color: const Color(0xFF52BE80),
                      onTap: () =>
                          Navigator.of(context).push(_slideRoute(const ProfileScreen())),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NotificationBell extends StatefulWidget {
  @override
  State<_NotificationBell> createState() => _NotificationBellState();
}

class _NotificationBellState extends State<_NotificationBell>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 400),
        lowerBound: -0.05,
        upperBound: 0.05);
    Future.delayed(const Duration(milliseconds: 2000), () {
      if (mounted) _ctrl.repeat(reverse: true);
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: AppColors.blueLight,
          borderRadius: BorderRadius.circular(12),
        ),
        child: RotationTransition(
          turns: _ctrl,
          child: const Icon(Icons.notifications_outlined,
              color: AppColors.button, size: 22),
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
        vsync: this, duration: const Duration(milliseconds: 1400));
    _count =
        Tween<double>(begin: 0, end: 48).animate(
            CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    Future.delayed(const Duration(milliseconds: 400),
        () => mounted ? _ctrl.forward() : null);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.impactGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.green.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'TU IMPACTO',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.75),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 6),
                AnimatedBuilder(
                  animation: _count,
                  builder: (_, __) => Text(
                    '${_count.value.toInt()} kg',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'reciclados este mes',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.trending_up,
                        color: Colors.white, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      '+12% vs. mes anterior',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Icon(Icons.eco_rounded, color: Colors.white54, size: 56),
        ],
      ),
    );
  }
}

class _FunctionCard extends StatefulWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _FunctionCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  State<_FunctionCard> createState() => _FunctionCardState();
}

class _FunctionCardState extends State<_FunctionCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 100));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.94 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadow.withOpacity(0.7),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: widget.color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(widget.icon, color: widget.color, size: 28),
              ),
              const SizedBox(height: 10),
              Text(
                widget.label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.text,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
