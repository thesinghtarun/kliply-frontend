import 'package:flutter/material.dart';
import 'package:kliply/static/app_color.dart';

/// A glossy, 3D-shaded sphere/circle drawn with [CustomPaint].
class GlowCircle extends StatelessWidget {
  const GlowCircle({
    super.key,
    this.size = 24,
    this.baseColor = AppColor.blue,
    this.deepColor = AppColor.deepBlue,
    this.highlightColor = AppColor.cyanHighlight,
    this.highlightAlignment = const Alignment(0.35, -0.35),
    this.showGlow = true,
  });

  final double size;
  final Color baseColor;
  final Color deepColor;
  final Color highlightColor;
  final Alignment highlightAlignment;
  final bool showGlow;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _GlowCirclePainter(
        baseColor: baseColor,
        deepColor: deepColor,
        highlightColor: highlightColor,
        highlightAlignment: highlightAlignment,
        showGlow: showGlow,
      ),
    );
  }
}

class _GlowCirclePainter extends CustomPainter {
  _GlowCirclePainter({
    required this.baseColor,
    required this.deepColor,
    required this.highlightColor,
    required this.highlightAlignment,
    required this.showGlow,
  });

  final Color baseColor;
  final Color deepColor;
  final Color highlightColor;
  final Alignment highlightAlignment;
  final bool showGlow;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.shortestSide / 2;

    if (showGlow) {
      final glowPaint = Paint()
        ..color = baseColor.withAlpha(115)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, radius * 0.35);
      canvas.drawCircle(center, radius * 0.95, glowPaint);
    }

    final spherePaint = Paint()
      ..shader = RadialGradient(
        center: highlightAlignment,
        radius: 0.92,
        colors: [
          highlightColor,
          baseColor,
          deepColor,
        ],
        stops: const [0.0, 0.38, 1.0],
      ).createShader(rect);

    canvas.drawCircle(center, radius, spherePaint);
  }

  @override
  bool shouldRepaint(covariant _GlowCirclePainter oldDelegate) {
    return oldDelegate.baseColor != baseColor ||
        oldDelegate.deepColor != deepColor ||
        oldDelegate.highlightColor != highlightColor ||
        oldDelegate.highlightAlignment != highlightAlignment ||
        oldDelegate.showGlow != showGlow;
  }
}
