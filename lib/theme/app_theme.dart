import 'package:flutter/material.dart';

// ─── Paleta de colores definida en el diseño ──────────────────────────────────
class AppColors {
  // Base
  static const Color background = Color(0xFFFDFEFE); // Blanco nieve
  static const Color green      = Color(0xFF48C9B0); // Verde jade suave
  static const Color blue       = Color(0xFF5DADE2); // Azul turquesa claro
  static const Color button     = Color(0xFF45B39D); // Verde azulado (botones)
  static const Color text       = Color(0xFF34495E); // Gris oscuro
  static const Color shadow     = Color(0xFFD4E6F1); // Azul muy claro (sombras)

  // Derivados
  static const Color textLight  = Color(0xFF7F8C8D);
  static const Color cardBg     = Color(0xFFFFFFFF);
  static const Color inputBg    = Color(0xFFF4FAFB);
  static const Color inputBorder= Color(0xFFCEE8E4);
  static const Color greenLight = Color(0xFFE8F8F5);
  static const Color blueLight  = Color(0xFFEBF5FB);

  // Gradiente splash
  static const LinearGradient splashGradient = LinearGradient(
    colors: [Color(0xFF48C9B0), Color(0xFF5DADE2)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Gradiente card impacto
  static const LinearGradient impactGradient = LinearGradient(
    colors: [Color(0xFF45B39D), Color(0xFF5DADE2)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: 'Roboto',
      colorScheme: ColorScheme.light(
        primary: AppColors.button,
        secondary: AppColors.blue,
        surface: AppColors.cardBg,
        background: AppColors.background,
        onPrimary: Colors.white,
        onBackground: AppColors.text,
        onSurface: AppColors.text,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: IconThemeData(color: AppColors.text),
        titleTextStyle: TextStyle(
          color: AppColors.text,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.inputBg,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.inputBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.inputBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              const BorderSide(color: AppColors.button, width: 1.5),
        ),
        hintStyle:
            const TextStyle(color: AppColors.textLight, fontSize: 14),
        prefixIconColor: AppColors.textLight,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.button,
          foregroundColor: Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          padding:
              const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
          elevation: 0,
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}
