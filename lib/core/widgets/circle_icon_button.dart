import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/widgets/interactive.dart';

/// Round icon control: theme toggle, menu, back to top, social links.
/// At least 44px so it is an easy tap target.
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.onTap,
    required this.semanticLabel,
    required this.iconBuilder,
    this.size = 44,
    this.color,
    this.hoverColor,
    this.fillColor,
    this.hoverFillColor,
    this.borderColor,
    this.lift = false,
    this.isLink = false,
  });

  final VoidCallback onTap;
  final String semanticLabel;

  /// Builds the icon in the current foreground colour.
  final Widget Function(Color color) iconBuilder;
  final double size;
  final Color? color;
  final Color? hoverColor;
  final Color? fillColor;
  final Color? hoverFillColor;
  final Color? borderColor;

  /// Rise 2px on hover.
  final bool lift;
  final bool isLink;

  @override
  Widget build(BuildContext context) {
    return Interactive(
      onTap: onTap,
      semanticLabel: semanticLabel,
      isLink: isLink,
      builder: (context, state) {
        final c = context.colors;
        final foreground = state.hovered && hoverColor != null
            ? hoverColor!
            : (color ?? c.ink);
        final fill = state.hovered
            ? (hoverFillColor ?? c.ink.withValues(alpha: 0.07))
            : (fillColor ?? c.ink.withValues(alpha: 0));

        return AnimatedScale(
          scale: state.pressed ? 0.94 : 1,
          duration: AppMotion.press,
          curve: AppMotion.easeOut,
          child: AnimatedContainer(
            duration: AppMotion.hover,
            curve: AppMotion.easeOut,
            width: size,
            height: size,
            transform: Matrix4.translationValues(
              0,
              lift && state.hovered && !state.pressed ? -2 : 0,
              0,
            ),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: fill,
              border: Border.all(color: borderColor ?? c.line, width: 1.2),
            ),
            foregroundDecoration: focusRing(
              context,
              state.focused,
              circle: true,
            ),
            child: Center(child: iconBuilder(foreground)),
          ),
        );
      },
    );
  }
}
