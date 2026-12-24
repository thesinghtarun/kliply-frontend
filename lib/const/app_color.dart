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

  // Quick Tool Gradients
  static const LinearGradient captionsGradient = LinearGradient(
    colors: [Color(0xFF00B4E6), Color(0xFF29D3F5)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient reframeGradient = LinearGradient(
    colors: [Color(0xFFFF5D8F), Color(0xFFFFA764)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient audioGradient = LinearGradient(
    colors: [Color(0xFF6A4BFF), Color(0xFF9B4DFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient thumbnailGradient = LinearGradient(
    colors: [Color(0xFFFF4E88), Color(0xFFFF8A9E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient magicEditorGradient = LinearGradient(
    colors: [Color(0xFF0A74DA), Color(0xFF22C3F1)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Home Feature Banner Gradients & Icon Colors
  static const LinearGradient bannerLanguageGradient = LinearGradient(
    colors: [Color(0xFFD9FFF2), Color(0xFFC0FBE7)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const Color bannerLanguageIconBg = Color(0xFFB5F5DE);
  static const Color bannerLanguageIcon = Color(0xFF00A870);

  static const LinearGradient bannerCaptionGradient = LinearGradient(
    colors: [Color(0xFFE8DFFF), Color(0xFFD1C1FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const Color bannerCaptionIconBg = Color(0xFFCBB8FF);
  static const Color bannerCaptionIcon = Color(0xFF5B35D5);

  static const LinearGradient bannerReframeGradient = LinearGradient(
    colors: [Color(0xFFFFDCE8), Color(0xFFFFC4D9)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const Color bannerReframeIconBg = Color(0xFFFFB5D0);
  static const Color bannerReframeIcon = Color(0xFFEB2F74);

  static const LinearGradient bannerThumbnailGradient = LinearGradient(
    colors: [Color(0xFFFFECC8), Color(0xFFFFDDA8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const Color bannerThumbnailIconBg = Color(0xFFFDE0A6);
  static const Color bannerThumbnailIcon = Color(0xFFC97A00);

  static const LinearGradient bannerAutoEditGradient = LinearGradient(
    colors: [Color(0xFFD9ECFF), Color(0xFFB5D8FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const Color bannerAutoEditIconBg = Color(0xFFB8DAFF);
  static const Color bannerAutoEditIcon = Color(0xFF10214B);
}

