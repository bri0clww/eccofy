import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

class GuideScreen extends StatefulWidget {
  const GuideScreen({super.key});

  @override
  State<GuideScreen> createState() => _GuideScreenState();
}

class _GuideScreenState extends State<GuideScreen>
    with TickerProviderStateMixin {
  late AnimationController _listCtrl;
  late List<Animation<Offset>> _itemSlides;

  final _categories = const [
    _Category('Plástico', '24', '♻️', Color(0xFF5DADE2)),
    _Category('Vidrio', '12', '🫙', Color(0xFF48C9B0)),
    _Category('Papel', '18', '📄', Color(0xFF82E0AA)),
    _Category('Orgánico', '30', '🍃', Color(0xFF58D68D)),
    _Category('Metal', '9', '🔩', Color(0xFF85929E)),
    _Category('Electrónico', '14', '🔋', Color(0xFF7FB3D3)),
  ];

  @override
  void initState() {
    super.initState();
    _listCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900));
    _itemSlides = List.generate(
      _categories.length,
      (i) => Tween<Offset>(
        begin: const Offset(0.4, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: _listCtrl,
        curve: Interval(i * 0.1, 0.6 + i * 0.06, curve: Curves.easeOutCubic),
      )),
    );
    _listCtrl.forward();
  }

  @override
  void dispose() {
    _listCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar:
          EcoBottomNav(currentIndex: 2, onTap: (_) => Navigator.of(context).pop()),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Guía de reciclaje',
                        style: TextStyle(
                          color: AppColors.text,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        )),
                    const SizedBox(height: 4),
                    Text('Aprende qué va en cada contenedor',
                        style: TextStyle(
                            color: AppColors.textLight, fontSize: 13)),
                    const SizedBox(height: 16),

                    // Search bar
                    Container(
                      height: 46,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.inputBorder),
                      ),
                      child: Row(
                        children: [
                          const SizedBox(width: 12),
                          const Icon(Icons.search,
                              color: AppColors.textLight, size: 18),
                          const SizedBox(width: 8),
                          Text('¿Cómo reciclo una botella?',
                              style: TextStyle(
                                  color: AppColors.textLight, fontSize: 13)),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Tutorial of the day
                    _TutorialCard(),

                    const SizedBox(height: 24),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Categorías',
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            )),
                        Text('${_categories.length} tipos',
                            style: TextStyle(
                                color: AppColors.textLight, fontSize: 13)),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),

            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.25,
                ),
                delegate: SliverChildBuilderDelegate(
                  (ctx, i) => SlideTransition(
                    position: _itemSlides[i],
                    child: _CategoryCard(cat: _categories[i]),
                  ),
                  childCount: _categories.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TutorialCard extends StatefulWidget {
  @override
  State<_TutorialCard> createState() => _TutorialCardState();
}

class _TutorialCardState extends State<_TutorialCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 700));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween<double>(begin: 0.9, end: 1.0).animate(
          CurvedAnimation(parent: _ctrl, curve: Curves.easeOutBack)),
      child: FadeTransition(
        opacity: _ctrl,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: AppColors.impactGradient,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.green.withOpacity(0.25),
                blurRadius: 14,
                offset: const Offset(0, 6),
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
                      'TUTORIAL DEL DÍA',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.75),
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Cómo separar plásticos PET',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '5 pasos · 2 min de lectura',
                      style: TextStyle(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: 12),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.play_circle_filled_rounded,
                  color: Colors.white, size: 36),
            ],
          ),
        ),
      ),
    );
  }
}

class _Category {
  final String name;
  final String count;
  final String emoji;
  final Color color;

  const _Category(this.name, this.count, this.emoji, this.color);
}

class _CategoryCard extends StatefulWidget {
  final _Category cat;

  const _CategoryCard({required this.cat});

  @override
  State<_CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<_CategoryCard>
    with SingleTickerProviderStateMixin {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: () {},
      child: AnimatedScale(
        scale: _pressed ? 0.94 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadow.withOpacity(0.7),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: widget.cat.color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(widget.cat.emoji,
                      style: const TextStyle(fontSize: 22)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(widget.cat.name,
                        style: const TextStyle(
                          color: AppColors.text,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        )),
                    Row(
                      children: [
                        Text('${widget.cat.count} ',
                            style: TextStyle(
                              color: widget.cat.color,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            )),
                        const Icon(Icons.chevron_right,
                            size: 14, color: AppColors.textLight),
                        const Text('ítems',
                            style: TextStyle(
                                color: AppColors.textLight, fontSize: 11)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
