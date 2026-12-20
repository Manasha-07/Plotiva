import 'package:material_ui/material_ui.dart';

/// Smooth, lightweight entrance animation for cards and sections.
class FadeSlideIn extends StatelessWidget {
  const FadeSlideIn({
    super.key,
    required this.child,
    this.delayMs = 0,
    this.offsetY = 18,
    this.duration = const Duration(milliseconds: 460),
  });

  final Widget child;
  final int delayMs;
  final double offsetY;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    final total = duration + Duration(milliseconds: delayMs);
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: total,
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        final start = delayMs / total.inMilliseconds;
        final t = start >= 1.0
            ? 1.0
            : ((value - start) / (1.0 - start)).clamp(0.0, 1.0);
        final eased = Curves.easeOutCubic.transform(t);
        return Opacity(
          opacity: eased,
          child: Transform.translate(
            offset: Offset(0, (1 - eased) * offsetY),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}
