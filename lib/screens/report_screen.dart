import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen>
    with TickerProviderStateMixin {
  int _selectedType = 0;
  final _commentCtrl = TextEditingController();
  bool _isLoading = false;

  late AnimationController _contentCtrl;
  late Animation<Offset> _contentSlide;
  late Animation<double> _contentOpacity;

  final _types = const [
    _ReportType('Lleno', Icons.inbox_rounded, AppColors.button),
    _ReportType('Dañado', Icons.warning_amber_rounded, Color(0xFFE59866)),
    _ReportType('Mal uso', Icons.block_rounded, Color(0xFFEC7063)),
    _ReportType('Otro', Icons.more_horiz_rounded, AppColors.textLight),
  ];

  @override
  void initState() {
    super.initState();
    _contentCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _contentSlide =
        Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero)
            .animate(CurvedAnimation(
                parent: _contentCtrl, curve: Curves.easeOutCubic));
    _contentOpacity = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _contentCtrl, curve: Curves.easeIn));
    _contentCtrl.forward();
  }

  @override
  void dispose() {
    _commentCtrl.dispose();
    _contentCtrl.dispose();
    super.dispose();
  }

  void _submit() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 1000));
    if (!mounted) return;
    setState(() => _isLoading = false);
    _showSuccess();
  }

  void _showSuccess() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => _SuccessDialog(
        onClose: () {
          Navigator.of(context).pop(); // close dialog
          Navigator.of(context).pop(); // go back
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: const BackButton(),
        title: const Text('Reportar contenedor'),
      ),
      bottomNavigationBar:
          EcoBottomNav(currentIndex: 3, onTap: (_) => Navigator.of(context).pop()),
      body: SlideTransition(
        position: _contentSlide,
        child: FadeTransition(
          opacity: _contentOpacity,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SectionLabel('TIPO DE REPORTE'),
                const SizedBox(height: 12),

                // Type selector
                Row(
                  children: List.generate(_types.length, (i) {
                    final t = _types[i];
                    final isSelected = _selectedType == i;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedType = i),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? t.color.withOpacity(0.12)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: isSelected ? t.color : AppColors.inputBorder,
                              width: isSelected ? 1.5 : 1,
                            ),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: t.color.withOpacity(0.2),
                                      blurRadius: 8,
                                      offset: const Offset(0, 3),
                                    )
                                  ]
                                : null,
                          ),
                          child: Column(
                            children: [
                              Icon(t.icon,
                                  color: isSelected
                                      ? t.color
                                      : AppColors.textLight,
                                  size: 24),
                              const SizedBox(height: 6),
                              Text(
                                t.label,
                                style: TextStyle(
                                  color: isSelected
                                      ? t.color
                                      : AppColors.textLight,
                                  fontSize: 11,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 24),
                _SectionLabel('UBICACIÓN'),
                const SizedBox(height: 10),

                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.inputBorder),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.greenLight,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.location_on_rounded,
                            color: AppColors.button, size: 18),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Av. Reforma 245',
                                style: TextStyle(
                                  color: AppColors.text,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                )),
                            Text('Contenedor #C-1042 · Plástico',
                                style: TextStyle(
                                    color: AppColors.textLight,
                                    fontSize: 12)),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                            padding: EdgeInsets.zero),
                        child: const Text('Cambiar',
                            style: TextStyle(
                                color: AppColors.button, fontSize: 12)),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),
                _SectionLabel('FOTO (OPCIONAL)'),
                const SizedBox(height: 10),

                GestureDetector(
                  onTap: () {},
                  child: Container(
                    height: 120,
                    decoration: BoxDecoration(
                      color: AppColors.blueLight,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                          color: AppColors.inputBorder,
                          style: BorderStyle.solid),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.camera_alt_outlined,
                            color: AppColors.button, size: 28),
                        const SizedBox(height: 8),
                        Text('Tomar foto',
                            style: TextStyle(
                                color: AppColors.button,
                                fontWeight: FontWeight.w600,
                                fontSize: 13)),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),
                _SectionLabel('COMENTARIO'),
                const SizedBox(height: 10),

                TextField(
                  controller: _commentCtrl,
                  maxLines: 3,
                  style: const TextStyle(color: AppColors.text, fontSize: 14),
                  decoration: const InputDecoration(
                    hintText: 'Describe el estado del contenedor...',
                    alignLabelWithHint: true,
                  ),
                ),

                const SizedBox(height: 32),

                EcoButton(
                  label: 'Enviar reporte',
                  onPressed: _submit,
                  isLoading: _isLoading,
                ),

                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ReportType {
  final String label;
  final IconData icon;
  final Color color;

  const _ReportType(this.label, this.icon, this.color);
}

class _SectionLabel extends StatelessWidget {
  final String text;

  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.textLight,
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.8,
      ),
    );
  }
}

class _SuccessDialog extends StatefulWidget {
  final VoidCallback onClose;

  const _SuccessDialog({required this.onClose});

  @override
  State<_SuccessDialog> createState() => _SuccessDialogState();
}

class _SuccessDialogState extends State<_SuccessDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));
    _scale = Tween<double>(begin: 0.5, end: 1.0).animate(
        CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: ScaleTransition(
          scale: _scale,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: AppColors.greenLight,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_circle_rounded,
                    color: AppColors.button, size: 44),
              ),
              const SizedBox(height: 16),
              const Text('¡Reporte enviado!',
                  style: TextStyle(
                    color: AppColors.text,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  )),
              const SizedBox(height: 8),
              Text(
                'Gracias por contribuir.\nHemos registrado tu reporte.',
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: AppColors.textLight, fontSize: 13, height: 1.5),
              ),
              const SizedBox(height: 24),
              EcoButton(label: 'Listo', onPressed: widget.onClose),
            ],
          ),
        ),
      ),
    );
  }
}
