import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> with TickerProviderStateMixin {
  int _selectedCenter = 0;

  late AnimationController _panelCtrl;
  late Animation<Offset> _panelSlide;

  final _centers = [
    _Center('Centro EcoNorte', '320 m', true,
        ['Plástico', 'Vidrio', 'Papel'], const Offset(0.28, 0.38)),
    _Center('Punto Verde Sur', '850 m', false,
        ['Orgánico', 'Metal'], const Offset(0.55, 0.52)),
    _Center('EcoHub Centro', '1.2 km', true,
        ['Electrónico', 'Plástico'], const Offset(0.68, 0.3)),
  ];

  @override
  void initState() {
    super.initState();
    _panelCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));
    _panelSlide =
        Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero)
            .animate(
                CurvedAnimation(parent: _panelCtrl, curve: Curves.easeOutCubic));
    Future.delayed(const Duration(milliseconds: 300), _panelCtrl.forward);
  }

  @override
  void dispose() {
    _panelCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar:
          EcoBottomNav(currentIndex: 1, onTap: (_) => Navigator.of(context).pop()),
      body: SafeArea(
        child: Column(
          children: [
            // Search bar
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 46,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.inputBorder),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.shadow.withOpacity(0.5),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          const SizedBox(width: 12),
                          const Icon(Icons.search,
                              color: AppColors.textLight, size: 20),
                          const SizedBox(width: 8),
                          Text('Buscar centro o contenedor',
                              style: TextStyle(
                                  color: AppColors.textLight, fontSize: 14)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      gradient: AppColors.impactGradient,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.filter_alt_rounded,
                        color: Colors.white, size: 20),
                  ),
                ],
              ),
            ),

            // Map area
            Expanded(
              child: Stack(
                children: [
                  // Map placeholder
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD5E8F0),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Stack(
                        children: [
                          CustomPaint(
                            size: Size.infinite,
                            painter: _MapPainter(),
                          ),
                          // Center pins
                          ..._centers.asMap().entries.map((e) {
                            final i = e.key;
                            final c = e.value;
                            return LayoutBuilder(
                              builder: (ctx, constraints) {
                                return Positioned(
                                  left: constraints.maxWidth * c.pos.dx,
                                  top: constraints.maxHeight * c.pos.dy,
                                  child: GestureDetector(
                                    onTap: () =>
                                        setState(() => _selectedCenter = i),
                                    child: AnimatedScale(
                                      scale: _selectedCenter == i ? 1.2 : 1.0,
                                      duration:
                                          const Duration(milliseconds: 200),
                                      child: _MapPin(
                                          label: c.name.split(' ').last,
                                          isSelected: _selectedCenter == i),
                                    ),
                                  ),
                                );
                              },
                            );
                          }),

                          // GPS button
                          Positioned(
                            right: 16,
                            bottom: 16,
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.shadow,
                                    blurRadius: 8,
                                  ),
                                ],
                              ),
                              child: const Icon(Icons.navigation_rounded,
                                  color: AppColors.button, size: 20),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Bottom panel
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: SlideTransition(
                      position: _panelSlide,
                      child: _CenterPanel(
                          center: _centers[_selectedCenter]),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Center {
  final String name;
  final String distance;
  final bool isOpen;
  final List<String> types;
  final Offset pos;

  const _Center(this.name, this.distance, this.isOpen, this.types, this.pos);
}

class _MapPin extends StatelessWidget {
  final String label;
  final bool isSelected;

  const _MapPin({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: isSelected
              ? const EdgeInsets.symmetric(horizontal: 8, vertical: 4)
              : null,
          decoration: BoxDecoration(
            color: isSelected ? AppColors.button : Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                  color: AppColors.green.withOpacity(0.3), blurRadius: 6),
            ],
          ),
          child: isSelected
              ? Text(label,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold))
              : Padding(
                  padding: const EdgeInsets.all(6),
                  child: Icon(Icons.location_on_rounded,
                      color: AppColors.button, size: 18),
                ),
        ),
        if (isSelected)
          Container(
            width: 2,
            height: 8,
            color: AppColors.button,
          ),
      ],
    );
  }
}

class _CenterPanel extends StatelessWidget {
  final _Center center;

  const _CenterPanel({required this.center});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withOpacity(0.8),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(center.name,
                    style: const TextStyle(
                      color: AppColors.text,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    )),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text('A ${center.distance} · ',
                        style: TextStyle(
                            color: AppColors.textLight, fontSize: 12)),
                    Text(
                      center.isOpen ? 'Abierto hasta 20:00' : 'Cerrado',
                      style: TextStyle(
                        color: center.isOpen
                            ? AppColors.green
                            : Colors.redAccent,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  children: center.types
                      .map((t) => Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.greenLight,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(t,
                                style: const TextStyle(
                                  color: AppColors.button,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                )),
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: AppColors.impactGradient,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.navigation_rounded,
                color: Colors.white, size: 22),
          ),
        ],
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = Colors.white.withOpacity(0.7)
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;

    final linePaint = Paint()
      ..color = Colors.white.withOpacity(0.4)
      ..strokeWidth = 5;

    // Horizontal roads
    for (var i = 0; i < 4; i++) {
      final y = size.height * (0.25 + i * 0.18);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), roadPaint);
    }
    // Vertical roads
    for (var i = 0; i < 4; i++) {
      final x = size.width * (0.2 + i * 0.2);
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), roadPaint);
    }

    // Green area
    final greenPaint = Paint()
      ..color = AppColors.green.withOpacity(0.2);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.08, size.height * 0.42,
            size.width * 0.28, size.height * 0.22),
        const Radius.circular(12),
      ),
      greenPaint,
    );

    // Blue area (water)
    final bluePaint = Paint()
      ..color = AppColors.blue.withOpacity(0.15);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.58, size.height * 0.1,
            size.width * 0.35, size.height * 0.15),
        const Radius.circular(6),
      ),
      bluePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}
