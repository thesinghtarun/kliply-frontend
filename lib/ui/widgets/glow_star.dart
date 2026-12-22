import 'package:flutter/material.dart';
import 'package:kliply/static/app_color.dart';

/// A glossy, 4-pointed rounded sparkle star drawn with [CustomPaint].
class GlowStar extends StatelessWidget {
  const GlowStar({
    super.key,
    this.size = 36,
    this.colors = const [
      AppColor.starPink,
      AppColor.purple,
      AppColor.blue,
    ],
    this.rotation = 0.0,
    this.cornerRoundness = 0.14,
    this.innerCurve = 0.24,
    this.showGlow = true,
    this.showSpecular = true,
  });

  final double size;
  final List<Color> colors;
  final double rotation;
  final double cornerRoundness;
  final double innerCurve;
  final bool showGlow;
  final bool showSpecular;

  @override
  Widget build(BuildContext context) {
    Widget painted = CustomPaint(
      size: Size.square(size),
      painter: _GlowStarPainter(
        colors: colors,
        cornerRoundness: cornerRoundness,
        innerCurve: innerCurve,
        showGlow: showGlow,
        showSpecular: showSpecular,
      ),
    );

    if (rotation != 0.0) {
      painted = Transform.rotate(angle: rotation, child: painted);
    }

    return painted;
  }
}

class _GlowStarPainter extends CustomPainter {
  _GlowStarPainter({
    required this.colors,
    required this.cornerRoundness,
    required this.innerCurve,
    required this.showGlow,
    required this.showSpecular,
  });

  final List<Color> colors;
  final double cornerRoundness;
  final double innerCurve;
  final bool showGlow;
  final bool showSpecular;

  Path _buildStarPath(Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = size.shortestSide / 2;

    final tipH = r * cornerRoundness;
    final tipW = r * (cornerRoundness * 0.78);
    final waist = r * innerCurve;

    return Path()
      // Top rounded tip
      ..moveTo(cx - tipW, cy - r + tipH)
      ..quadraticBezierTo(cx, cy - r, cx + tipW, cy - r + tipH)
      // Top-right concave curve
      ..quadraticBezierTo(cx + waist, cy - waist, cx + r - tipH, cy - tipW)
      // Right rounded tip
      ..quadraticBezierTo(cx + r, cy, cx + r - tipH, cy + tipW)
      // Bottom-right concave curve
      ..quadraticBezierTo(cx + waist, cy + waist, cx + tipW, cy + r - tipH)
      // Bottom rounded tip
      ..quadraticBezierTo(cx, cy + r, cx - tipW, cy + r - tipH)
      // Bottom-left concave curve
      ..quadraticBezierTo(cx - waist, cy + waist, cx - r + tipH, cy + tipW)
      // Left rounded tip
      ..quadraticBezierTo(cx - r, cy, cx - r + tipH, cy - tipW)
      // Top-left concave curve
      ..quadraticBezierTo(cx - waist, cy - waist, cx - tipW, cy - r + tipH)
      ..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final path = _buildStarPath(size);

    // 1. Soft outer ambient glow
    if (showGlow) {
      final glowPaint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors.map((c) => c.withAlpha(140)).toList(),
        ).createShader(rect)
        ..maskFilter = MaskFilter.blur(
          BlurStyle.normal,
          size.shortestSide * 0.14,
        );
      canvas.drawPath(path, glowPaint);
    }

    // 2. Main gradient body
    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: colors,
      ).createShader(rect);
    canvas.drawPath(path, fillPaint);

    // 3. Glossy specular highlight + inner rim bevel
    if (showSpecular) {
      canvas.save();
      canvas.clipPath(path);

      final sheenPaint = Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.28, -0.28),
          radius: 0.72,
          colors: [
            Colors.white.withAlpha(135),
            Colors.white.withAlpha(25),
            Colors.transparent,
          ],
          stops: const [0.0, 0.45, 1.0],
        ).createShader(rect);
      canvas.drawPath(path, sheenPaint);

      final rimPaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = size.shortestSide * 0.06
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColor.ink.withAlpha(210),
            AppColor.cyanRim.withAlpha(165),
          ],
        ).createShader(rect)
        ..maskFilter = MaskFilter.blur(
          BlurStyle.normal,
          size.shortestSide * 0.018,
        );
      canvas.drawPath(path, rimPaint);

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _GlowStarPainter oldDelegate) {
    return oldDelegate.colors != colors ||
        oldDelegate.cornerRoundness != cornerRoundness ||
        oldDelegate.innerCurve != innerCurve ||
        oldDelegate.showGlow != showGlow ||
        oldDelegate.showSpecular != showSpecular;
  }
}
