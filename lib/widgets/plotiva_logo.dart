import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Custom crisp vector logo for PLOTIVA (feather quill + sparkles).
class PlotivaLogo extends StatelessWidget {
  const PlotivaLogo({
    super.key,
    this.size = 72,
    this.light = true,
    this.withBadge = true,
  });

  final double size;
  final bool light;
  final bool withBadge;

  @override
  Widget build(BuildContext context) {
    final mark = CustomPaint(
      size: Size.square(withBadge ? size * 0.62 : size),
      painter: _QuillMarkPainter(
        quillColor: light ? AppColors.white : AppColors.primary,
        spineColor: light ? AppColors.deepPurple : AppColors.white,
        sparkleColor: light ? AppColors.softLilac : AppColors.violet,
      ),
    );

    if (!withBadge) return mark;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: light
            ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.white.withValues(alpha: 0.24),
                  AppColors.softLilac.withValues(alpha: 0.12),
                ],
              )
            : AppColors.heroGradient,
        border: Border.all(
          color: light
              ? AppColors.white.withValues(alpha: 0.35)
              : AppColors.lavenderBorder,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: (light ? AppColors.deepPlum : AppColors.primary)
                .withValues(alpha: 0.22),
            blurRadius: size * 0.35,
            offset: Offset(0, size * 0.12),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: mark,
    );
  }
}

class _QuillMarkPainter extends CustomPainter {
  const _QuillMarkPainter({
    required this.quillColor,
    required this.spineColor,
    required this.sparkleColor,
  });

  final Color quillColor;
  final Color spineColor;
  final Color sparkleColor;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final quillPath = Path()
      ..moveTo(w * 0.80, h * 0.16)
      ..cubicTo(w * 0.56, h * 0.16, w * 0.31, h * 0.35, w * 0.19, h * 0.62)
      ..lineTo(w * 0.14, h * 0.86)
      ..lineTo(w * 0.39, h * 0.80)
      ..cubicTo(w * 0.66, h * 0.68, w * 0.84, h * 0.43, w * 0.84, h * 0.22)
      ..quadraticBezierTo(w * 0.84, h * 0.16, w * 0.80, h * 0.16)
      ..close();

    final quillPaint = Paint()
      ..color = quillColor
      ..style = PaintingStyle.fill;
    canvas.drawPath(quillPath, quillPaint);

    // Inner curved spine
    final spinePath = Path()
      ..moveTo(w * 0.10, h * 0.90)
      ..quadraticBezierTo(w * 0.38, h * 0.60, w * 0.70, h * 0.30);
    final spinePaint = Paint()
      ..color = spineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.055
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(spinePath, spinePaint);

    // Top-left 4-point sparkle
    _drawSparkle(canvas, Offset(w * 0.20, h * 0.26), w * 0.12, sparkleColor);
    // Bottom-right tiny sparkle
    _drawSparkle(canvas, Offset(w * 0.78, h * 0.78), w * 0.075, sparkleColor);
  }

  void _drawSparkle(Canvas canvas, Offset center, double radius, Color color) {
    final path = Path()
      ..moveTo(center.dx, center.dy - radius)
      ..lineTo(center.dx + radius * 0.30, center.dy - radius * 0.30)
      ..lineTo(center.dx + radius, center.dy)
      ..lineTo(center.dx + radius * 0.30, center.dy + radius * 0.30)
      ..lineTo(center.dx, center.dy + radius)
      ..lineTo(center.dx - radius * 0.30, center.dy + radius * 0.30)
      ..lineTo(center.dx - radius, center.dy)
      ..lineTo(center.dx - radius * 0.30, center.dy - radius * 0.30)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _QuillMarkPainter oldDelegate) {
    return oldDelegate.quillColor != quillColor ||
        oldDelegate.spineColor != spineColor ||
        oldDelegate.sparkleColor != sparkleColor;
  }
}
