import 'package:material_ui/material_ui.dart';

/// Core color palette for PLOTIVA: deep purple, soft lavender, and crisp white.
class AppColors {
  const AppColors._();

  // Brand purples
  static const Color deepPlum = Color(0xFF2E1065);
  static const Color deepPurple = Color(0xFF4C1D95);
  static const Color primary = Color(0xFF6D28D9);
  static const Color violet = Color(0xFF7C3AED);
  static const Color orchid = Color(0xFF9333EA);

  // Lavenders
  static const Color lilac = Color(0xFFA78BFA);
  static const Color softLilac = Color(0xFFC4B5FD);
  static const Color lavenderBorder = Color(0xFFE4DCFE);
  static const Color lavenderSoft = Color(0xFFEDE9FE);
  static const Color lavenderMist = Color(0xFFF6F3FF);
  static const Color background = Color(0xFFFAF8FF);

  // Neutrals & ink
  static const Color white = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF1E1B4B);
  static const Color inkSecondary = Color(0xFF544F70);
  static const Color inkMuted = Color(0xFF7D779B);

  // Semantic accents
  static const Color favorite = Color(0xFFE11D74);
  static const Color favoriteSoft = Color(0xFFFCE7F3);
  static const Color success = Color(0xFF059669);
  static const Color successSoft = Color(0xFFECFDF5);
  static const Color danger = Color(0xFFDC2626);
  static const Color dangerSoft = Color(0xFFFEF2F2);
  static const Color gold = Color(0xFFF59E0B);

  // Gradients
  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2E1065), Color(0xFF5B21B6), Color(0xFF7C3AED)],
  );

  static const LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1E0A47), Color(0xFF3B1378), Color(0xFF6D28D9)],
  );

  static const LinearGradient primaryButtonGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF5B21B6), Color(0xFF7C3AED)],
  );
}
