import 'package:flutter/material.dart';

class AppColor {
  AppColor._();

  // Brand & Accent
  static const Color purple = Color(0xFF7546F5);
  static const Color blue = Color(0xFF3978FF);
  static const Color accent = Color(0xFFA65BFF);

  // Dark Theme Surfaces
  static const Color bg = Color(0xFF090D1B);
  static const Color surface = Color(0xFF141A2B);
  static const Color raised = Color(0xFF20283B);

  // Dark Theme Text
  static const Color ink = Color(0xFFFFFFFF);
  static const Color muted = Color(0xFFA7B0C4);

  // Status
  static const Color success = Color(0xFF20C997);
  static const Color error = Color(0xFFFF5B72);

  // Light Theme
  static const Color lightBackground = Color(0xFFF6F7FC);
  static const Color lightText = Color(0xFF171A2B);

  // Semantic Aliases
  static const Color primary = purple;
  static const Color secondary = blue;
  static const Color background = bg;
  static const Color textPrimary = ink;
  static const Color textSecondary = muted;
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Colors.transparent;

  // Supporting UI & Accent Tones
  static const Color softPurple = Color(0xFFECE4FF);
  static const Color dotInactive = Color(0xFFD9D4E5);
  static const Color navSurface = Color(0xFF17191F);
  static const Color navSelected = Color(0xFF8B7CFF);
  static const Color deepPurple = Color(0xFF3E1185);
  static const Color deepBlue = Color(0xFF00147A);
  static const Color starPink = Color(0xFFD96BFF);
  static const Color cyanHighlight = Color(0xFFE8FFFF);
  static const Color cyanRim = Color(0xFF8BE9FF);

  // Gradients
  static const LinearGradient aiGradient = LinearGradient(
    colors: [purple, blue],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
