import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/widgets/interactive.dart';

/// A text link whose underline draws from the left on hover or focus,
/// and stays drawn while [active] (the current section in the nav).
///
/// The underline is laid over the text with a Stack, so the link always
/// sizes to its text: it never measures itself with intrinsic widths, which
/// can go stale when the web font finishes loading and squeeze the label.
class HoverLink extends StatelessWidget {
  const HoverLink({
    super.key,
    required this.label,
    required this.onTap,
    required this.style,
    this.active = false,
    this.lineColor,
    this.semanticLabel,
    this.singleLine = true,
  });

  final String label;
  final VoidCallback onTap;
  final TextStyle style;
  final bool active;
  final Color? lineColor;
  final String? semanticLabel;

  /// Keep the label on one line (nav links). Turn off for long text.
  final bool singleLine;

  @override
  Widget build(BuildContext context) {
    return Interactive(
      onTap: onTap,
      isLink: true,
      semanticLabel: semanticLabel ?? label,
      builder: (context, state) {
        final on = active || state.hovered || state.focused;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(
                label,
                style: style,
                maxLines: singleLine ? 1 : null,
                softWrap: !singleLine,
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(end: on ? 1 : 0),
                duration: AppMotion.hover,
                curve: AppMotion.easeOut,
                builder: (context, value, child) => Transform(
                  alignment: Alignment.centerLeft,
                  transform: Matrix4.diagonal3Values(value, 1, 1),
                  child: child,
                ),
                child: Container(
                  height: 1.5,
                  color: lineColor ?? context.colors.accent,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
