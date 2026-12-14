import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/app_typography.dart';
import 'package:portfolio/core/widgets/interactive.dart';

/// The site's one button pair: a solid primary and an outlined secondary.
///
/// Hover: lifts 2px (primary gains a soft shadow, its arrow steps right).
/// Press: scales to 0.97.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onTap,
    this.primary = true,
    this.icon,
    this.expand = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool primary;
  final IconData? icon;

  /// Full width, for phones.
  final bool expand;

  @override
  Widget build(BuildContext context) {
    return Interactive(
      onTap: onTap,
      semanticLabel: label,
      builder: (context, state) {
        final c = context.colors;
        final lifted = state.hovered && !state.pressed;
        final foreground = primary ? c.onInverse : c.ink;
        final fill = primary
            ? c.inverse
            : (state.hovered
                  ? c.ink.withValues(alpha: 0.06)
                  : c.ink.withValues(alpha: 0));
        final border = primary
            ? c.inverse
            : (state.hovered ? c.ink : c.ink.withValues(alpha: 0.3));
        final radius = BorderRadius.circular(999);

        return AnimatedScale(
          scale: state.pressed ? 0.97 : 1,
          duration: AppMotion.press,
          curve: AppMotion.easeOut,
          child: AnimatedContainer(
            duration: AppMotion.hover,
            curve: AppMotion.easeOut,
            height: 54,
            width: expand ? double.infinity : null,
            alignment: expand ? Alignment.center : null,
            padding: const EdgeInsets.symmetric(horizontal: 28),
            transform: Matrix4.translationValues(0, lifted ? -2 : 0, 0),
            decoration: BoxDecoration(
              color: fill,
              borderRadius: radius,
              border: Border.all(color: border, width: 1.2),
              boxShadow: [
                BoxShadow(
                  color: primary && lifted
                      ? c.shadow
                      : c.shadow.withValues(alpha: 0),
                  blurRadius: lifted ? 24 : 8,
                  offset: Offset(0, lifted ? 10 : 4),
                ),
              ],
            ),
            foregroundDecoration: focusRing(
              context,
              state.focused,
              radius: radius,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(label, style: AppText.label(context, color: foreground)),
                if (icon != null) ...[
                  const SizedBox(width: 10),
                  AnimatedSlide(
                    offset: Offset(state.hovered ? 0.25 : 0, 0),
                    duration: AppMotion.hover,
                    curve: AppMotion.easeOut,
                    child: Icon(icon, size: 18, color: foreground),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
