import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';
import '../services/auth_service.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  final AuthService _auth = AuthService();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _loading = false;
  bool _googleLoading = false;
  bool _obscure = true;

  late AnimationController _formCtrl;
  late Animation<Offset> _formSlide;
  late Animation<double> _formOpacity;

  @override
  void initState() {
    super.initState();
    _formCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _formSlide =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
            CurvedAnimation(parent: _formCtrl, curve: Curves.easeOutCubic));
    _formOpacity = Tween<double>(begin: 0, end: 1).animate(_formCtrl);

    Future.delayed(const Duration(milliseconds: 100), _formCtrl.forward);
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _formCtrl.dispose();
    super.dispose();
  }

  void _login() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    setState(() => _loading = false);
    _goHome();
  }

  Future<void> _googleLogin() async {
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
      ),
      body: SlideTransition(
        position: _formSlide,
        child: FadeTransition(
          opacity: _formOpacity,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Iniciar sesión',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    )),
                const SizedBox(height: 6),
                Text('Bienvenido de nuevo',
                    style: TextStyle(
                        color: AppColors.textLight, fontSize: 14)),

                const SizedBox(height: 32),

                EcoInput(
                  hint: 'Correo electrónico',
                  prefixIcon: Icons.email_outlined,
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _passCtrl,
                  obscureText: _obscure,
                  style: const TextStyle(color: AppColors.text, fontSize: 14),
                  decoration: InputDecoration(
                    hintText: 'Contraseña',
                    filled: true,
                    fillColor: AppColors.inputBg,
                    prefixIcon: const Icon(Icons.lock_outline, size: 18,
                        color: AppColors.textLight),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscure
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: AppColors.textLight,
                        size: 18,
                      ),
                      onPressed: () =>
                          setState(() => _obscure = !_obscure),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          const BorderSide(color: AppColors.inputBorder),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          const BorderSide(color: AppColors.inputBorder),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                          color: AppColors.button, width: 1.5),
                    ),
                  ),
                ),

                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text('¿Olvidaste tu contraseña?',
                        style: TextStyle(
                            color: AppColors.button, fontSize: 13)),
                  ),
                ),

                const SizedBox(height: 8),
                EcoButton(
                    label: 'Iniciar sesión',
                    onPressed: _login,
                    isLoading: _loading),

                const SizedBox(height: 24),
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
                  onPressed: _googleLogin,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
