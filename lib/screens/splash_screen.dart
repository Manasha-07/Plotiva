import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../state/plotiva_controller.dart';
import '../theme/app_colors.dart';
import '../widgets/plotiva_logo.dart';
import 'main_shell.dart';
import 'welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim;
  late final Animation<double> _scale;
  late final Animation<double> _fade;
  late final Animation<double> _ringScale;
  Timer? _navTimer;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1150),
    );
    _scale = CurvedAnimation(
      parent: _anim,
      curve: const Interval(0.0, 0.72, curve: Curves.easeOutBack),
    );
    _fade = CurvedAnimation(
      parent: _anim,
      curve: const Interval(0.2, 0.9, curve: Curves.easeOut),
    );
    _ringScale = CurvedAnimation(
      parent: _anim,
      curve: const Interval(0.1, 1.0, curve: Curves.easeOutCubic),
    );
    _anim.forward();

    _navTimer = Timer(const Duration(milliseconds: 1850), _goNext);
  }

  void _goNext() {
    if (!mounted) return;
    final controller = PlotivaScope.of(context);
    final Widget destination = controller.isOnboardingDone
        ? const MainShell()
        : const WelcomeScreen();

    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 520),
        pageBuilder: (context, animation, secondaryAnimation) => destination,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: child,
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _navTimer?.cancel();
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.splashGradient),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Decorative ambient orbs
            Positioned(
              top: -70,
              right: -60,
              child: Container(
                width: 240,
                height: 240,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.lilac.withValues(alpha: 0.14),
                ),
              ),
            ),
            Positioned(
              bottom: -90,
              left: -70,
              child: Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.orchid.withValues(alpha: 0.16),
                ),
              ),
            ),
            // Animated expanding halo
            AnimatedBuilder(
              animation: _anim,
              builder: (context, _) {
                final v = _ringScale.value;
                return Transform.scale(
                  scale: 0.7 + (v * 0.9),
                  child: Opacity(
                    opacity: (1 - v) * 0.35,
                    child: Container(
                      width: 170,
                      height: 170,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.softLilac,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ScaleTransition(
                  scale: _scale,
                  child: const PlotivaLogo(size: 98, light: true),
                ),
                const SizedBox(height: 24),
                FadeTransition(
                  opacity: _fade,
                  child: const Column(
                    children: [
                      Text(
                        'PLOTIVA',
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 6.5,
                          color: AppColors.white,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Where every story begins',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 0.5,
                          color: AppColors.lavenderSoft,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: 42,
              child: FadeTransition(
                opacity: _fade,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.offline_bolt_rounded,
                      size: 14,
                      color: AppColors.softLilac.withValues(alpha: 0.85),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Offline creative writing studio',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: AppColors.lavenderSoft.withValues(alpha: 0.82),
                        letterSpacing: 0.2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
