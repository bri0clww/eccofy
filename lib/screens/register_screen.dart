import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';
import '../services/auth_service.dart';
import 'home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen>
    with TickerProviderStateMixin {
  final AuthService _auth = AuthService();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _acceptTerms = false;
  bool _loading = false;
  bool _googleLoading = false;

  late AnimationController _animCtrl;
  late List<Animation<Offset>> _fieldSlides;
  late List<Animation<double>> _fieldOpacities;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900));

    _fieldSlides = List.generate(
      5,
      (i) => Tween<Offset>(
        begin: const Offset(0.3, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: _animCtrl,
        curve: Interval(i * 0.12, 0.6 + i * 0.08,
            curve: Curves.easeOutCubic),
      )),
    );

    _fieldOpacities = List.generate(
      5,
      (i) => Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
        parent: _animCtrl,
        curve: Interval(i * 0.12, 0.6 + i * 0.08, curve: Curves.easeIn),
      )),
    );

    _animCtrl.forward();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    _animCtrl.dispose();
    super.dispose();
  }

  Widget _animated(int i, Widget child) => SlideTransition(
        position: _fieldSlides[i],
        child: FadeTransition(opacity: _fieldOpacities[i], child: child),
      );

  void _register() async {
    if (!_acceptTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Acepta los términos y condiciones'),
          backgroundColor: AppColors.green,
        ),
      );
      return;
    }
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    _goHome();
  }

  Future<void> _googleRegister() async {
    setState(() => _googleLoading = true);
    final account = await _auth.signInWithGoogle();
    if (!mounted) return;
    setState(() => _googleLoading = false);
    if (account != null) _goHome();
  }

  void _goHome() {
    Navigator.of(context).pushAndRemoveUntil(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, __, ___) => const HomeScreen(),
        transitionsBuilder: (_, a, __, child) =>
            FadeTransition(opacity: a, child: child),
      ),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: const BackButton(),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                'Paso 1 de 2',
                style: TextStyle(
                    color: AppColors.textLight, fontSize: 13),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding:
            const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _animated(
              0,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Crear cuenta',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      )),
                  const SizedBox(height: 6),
                  Text('Empieza a reciclar y suma puntos verdes',
                      style: TextStyle(
                          color: AppColors.textLight, fontSize: 14)),
                ],
              ),
            ),

            const SizedBox(height: 28),

            _animated(
              1,
              EcoInput(
                hint: 'Nombre completo',
                prefixIcon: Icons.person_outline,
                controller: _nameCtrl,
              ),
            ),
            const SizedBox(height: 12),

            _animated(
              2,
              EcoInput(
                hint: 'Correo electrónico',
                prefixIcon: Icons.email_outlined,
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
              ),
            ),
            const SizedBox(height: 12),

            _animated(
              2,
              EcoInput(
                hint: 'Contraseña',
                prefixIcon: Icons.lock_outline,
                obscure: true,
                controller: _passCtrl,
              ),
            ),
            const SizedBox(height: 12),

            _animated(
              3,
              EcoInput(
                hint: 'Confirmar contraseña',
                prefixIcon: Icons.lock_outline,
                obscure: true,
                controller: _confirmCtrl,
              ),
            ),

            const SizedBox(height: 16),

            _animated(
              3,
              GestureDetector(
                onTap: () =>
                    setState(() => _acceptTerms = !_acceptTerms),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 22,
                      height: 22,
                      child: Checkbox(
                        value: _acceptTerms,
                        onChanged: (v) =>
                            setState(() => _acceptTerms = v ?? false),
                        activeColor: AppColors.button,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4)),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: RichText(
                        text: const TextSpan(
                          style: TextStyle(
                              color: AppColors.textLight, fontSize: 13),
                          children: [
                            TextSpan(text: 'Acepto los '),
                            TextSpan(
                              text: 'Términos',
                              style: TextStyle(
                                  color: AppColors.button,
                                  fontWeight: FontWeight.w600),
                            ),
                            TextSpan(text: ' y la '),
                            TextSpan(
                              text: 'Política de privacidad',
                              style: TextStyle(
                                  color: AppColors.button,
                                  fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            _animated(
              4,
              Column(
                children: [
                  EcoButton(
                    label: 'Continuar',
                    onPressed: _register,
                    isLoading: _loading,
                  ),
                  const SizedBox(height: 20),
                  Row(children: [
                    const Expanded(
                        child: Divider(color: AppColors.inputBorder)),
                    Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 12),
                      child: Text('o regístrate con',
                          style: TextStyle(
                              color: AppColors.textLight, fontSize: 13)),
                    ),
                    const Expanded(
                        child: Divider(color: AppColors.inputBorder)),
                  ]),
                  const SizedBox(height: 16),
                  GoogleSignInButton(
                    isLoading: _googleLoading,
                    onPressed: _googleRegister,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
