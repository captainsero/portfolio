import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/app_typography.dart';
import 'package:portfolio/core/utils/responsive.dart';
import 'package:portfolio/core/widgets/motion/reveal.dart';

/// Every section sits in this: full-bleed colour, one centred column of
/// [maxContent] with the same left and right edge on every section.
class SectionShell extends StatelessWidget {
  const SectionShell({
    super.key,
    required this.child,
    this.color,
    this.padding,
  });

  static const double maxContent = 1200;

  final Widget child;
  final Color? color;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final gutter = context.gutter;
    return Container(
      width: double.infinity,
      color: color,
      padding:
          padding ?? EdgeInsets.symmetric(vertical: context.fluid(88, 144)),
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxContent + gutter * 2),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: gutter),
            child: SizedBox(width: double.infinity, child: child),
          ),
        ),
      ),
    );
  }
}

/// A section heading with one italic bronze word, and an optional intro.
/// The heading slides up from behind its own edge; the intro follows.
class SectionHeading extends StatelessWidget {
  const SectionHeading({
    super.key,
    required this.lead,
    required this.emphasis,
    this.trail = '',
    this.intro,
    this.color,
    this.emphasisColor,
    this.introColor,
  });

  final String lead;
  final String emphasis;
  final String trail;
  final String? intro;
  final Color? color;
  final Color? emphasisColor;
  final Color? introColor;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final base = AppText.h2(context, color: color);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Reveal(
          type: RevealType.mask,
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(text: lead),
                TextSpan(
                  text: emphasis,
                  style: AppText.emphasis(base, emphasisColor ?? c.accent),
                ),
                if (trail.isNotEmpty) TextSpan(text: trail),
              ],
            ),
            style: base,
          ),
        ),
        if (intro != null) ...[
          const SizedBox(height: 20),
          Reveal(
            delay: AppMotion.stagger * 2,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Text(
                intro!,
                style: AppText.bodyLarge(context, color: introColor),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
