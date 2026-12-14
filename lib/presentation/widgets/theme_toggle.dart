import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/theme/theme_controller.dart';
import 'package:portfolio/core/widgets/circle_icon_button.dart';

/// Sun / moon switch. The icon turns and scales in as the page cross-fades.
class ThemeToggle extends StatelessWidget {
  const ThemeToggle({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeController,
      builder: (context, mode, _) {
        final dark = mode == ThemeMode.dark;
        return CircleIconButton(
          onTap: themeController.toggle,
          semanticLabel: dark ? 'Switch to light mode' : 'Switch to dark mode',
          iconBuilder: (color) => AnimatedSwitcher(
            duration: AppMotion.theme,
            switchInCurve: AppMotion.easeOut,
            switchOutCurve: AppMotion.easeOut,
            transitionBuilder: (child, animation) => RotationTransition(
              turns: Tween<double>(begin: -0.2, end: 0).animate(animation),
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.7, end: 1).animate(animation),
                child: FadeTransition(opacity: animation, child: child),
              ),
            ),
            child: Icon(
              dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
              key: ValueKey<bool>(dark),
              size: 20,
              color: color,
            ),
          ),
        );
      },
    );
  }
}
