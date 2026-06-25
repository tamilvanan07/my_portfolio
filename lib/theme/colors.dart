import 'package:flutter/material.dart';

class AppColors {
  static bool isDarkMode = false; // Initial theme is white theme (isDarkMode = false)

  // Backgrounds
  static Color get background => isDarkMode ? const Color(0xff0f172a) : const Color(0xfff8fafc); // slate-900 vs slate-50
  static Color get cardBg => isDarkMode ? const Color(0xff1e293b) : const Color(0xffffffff); // slate-800 vs white
  static Color get cardBorder => isDarkMode ? const Color(0xff334155) : const Color(0xffe2e8f0); // slate-700 vs slate-200
  
  // Accents
  static const Color primary = Color(0xff6366f1); // Indigo
  static const Color secondary = Color(0xff06b6d4); // Cyan
  static const Color accent = Color(0xfff43f5e); // Rose
  
  // Text Colors
  static Color get textPrimary => isDarkMode ? const Color(0xfff8fafc) : const Color(0xff0f172a); // slate-50 vs slate-900
  static Color get textSecondary => isDarkMode ? const Color(0xff94a3b8) : const Color(0xff475569); // slate-400 vs slate-600
  static Color get textMuted => isDarkMode ? const Color(0xff64748b) : const Color(0xff94a3b8);
  
  // Gradients
  static Gradient get primaryGradient => const LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static Gradient get backgroundGradient => LinearGradient(
    colors: isDarkMode 
      ? [const Color(0xff0f172a), const Color(0xff020617)]
      : [const Color(0xfff8fafc), const Color(0xfff1f5f9)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  
  static Gradient get hoverGradient => const LinearGradient(
    colors: [Color(0xff818cf8), Color(0xff22d3ee)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
