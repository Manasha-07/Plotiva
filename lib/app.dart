import 'package:material_ui/material_ui.dart';

import 'screens/splash_screen.dart';
import 'state/plotiva_controller.dart';
import 'theme/app_theme.dart';

class PlotivaApp extends StatelessWidget {
  const PlotivaApp({
    super.key,
    required this.controller,
    this.home,
  });

  final PlotivaController controller;
  final Widget? home;

  @override
  Widget build(BuildContext context) {
    return PlotivaScope(
      controller: controller,
      child: MaterialApp(
        title: 'PLOTIVA',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        home: home ?? const SplashScreen(),
      ),
    );
  }
}
