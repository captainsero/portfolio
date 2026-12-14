import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/app_typography.dart';
import 'package:portfolio/core/widgets/motion/reveal.dart';
import 'package:portfolio/data/portfolio_content.dart';

/// A column of related tools under a hairline. Items rise in one by one.
class SkillGroup extends StatelessWidget {
  const SkillGroup({
    super.key,
    required this.group,
    this.delay = Duration.zero,
  });

  final SkillGroupInfo group;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Reveal(
          type: RevealType.fade,
          delay: delay,
          child: Container(height: 1, color: c.line),
        ),
        const SizedBox(height: 22),
        Reveal(
          delay: delay,
          child: Row(
            children: [
              Icon(group.icon, size: 22, color: c.accentText),
              const SizedBox(width: 12),
              Flexible(child: Text(group.title, style: AppText.h4(context))),
            ],
          ),
        ),
        const SizedBox(height: 14),
        for (var i = 0; i < group.items.length; i++)
          Reveal(
            delay: delay + AppMotion.stagger * (i + 1),
            distance: 14,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 7),
              child: Text(
                group.items[i],
                style: AppText.body(context, color: c.ink),
              ),
            ),
          ),
      ],
    );
  }
}
