import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/widgets/circle_icon_button.dart';

/// Floating "back to top" button. Appears after the first screen.
class BackToTop extends StatelessWidget {
  const BackToTop({super.key, required this.visible, required this.onTap});

  final ValueListenable<bool> visible;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return ValueListenableBuilder<bool>(
      valueListenable: visible,
      builder: (context, shown, _) => ExcludeFocus(
        excluding: !shown,
        child: IgnorePointer(
          ignoring: !shown,
          child: AnimatedOpacity(
            opacity: shown ? 1 : 0,
            duration: AppMotion.hover,
            curve: AppMotion.easeOut,
            child: AnimatedScale(
              scale: shown ? 1 : 0.9,
              duration: const Duration(milliseconds: 280),
              curve: AppMotion.easeOut,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: c.shadow,
                      blurRadius: 24,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: CircleIconButton(
                  size: 52,
                  onTap: onTap,
                  semanticLabel: 'Back to top',
                  lift: true,
                  fillColor: c.surface,
                  hoverFillColor: c.surface,
                  iconBuilder: (color) =>
                      Icon(Icons.arrow_upward_rounded, size: 20, color: color),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
