import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/app_typography.dart';
import 'package:portfolio/core/utils/responsive.dart';
import 'package:portfolio/core/widgets/motion/reveal.dart';
import 'package:portfolio/core/widgets/section_shell.dart';
import 'package:portfolio/data/portfolio_content.dart';
import 'package:portfolio/presentation/widgets/skill_group.dart';

/// The one banded section: bone in light mode, slate in dark mode.
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    const groups = PortfolioContent.skillGroups;
    final perRow = switch (context.screenType) {
      ScreenType.mobile => 1,
      ScreenType.tablet => 2,
      ScreenType.desktop => 3,
    };

    final rows = <Widget>[];
    for (var start = 0; start < groups.length; start += perRow) {
      final end = math.min(start + perRow, groups.length);
      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = start; i < start + perRow; i++) ...[
              if (i > start) const SizedBox(width: 32),
              Expanded(
                child: i < end
                    ? SkillGroup(
                        group: groups[i],
                        delay: AppMotion.stagger * ((i - start) * 2),
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ],
        ),
      );
    }

    return SectionShell(
      color: c.surfaceAlt,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeading(
            lead: 'Tools I ',
            emphasis: 'build with.',
            intro:
                'The stack behind the projects above, from the widget tree down to the database '
                'and the tools around it.',
            introColor: c.ink,
            emphasisColor: c.accentText,
          ),
          SizedBox(height: context.fluid(48, 80)),
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0) const SizedBox(height: 40),
            rows[i],
          ],
          SizedBox(height: context.fluid(48, 72)),
          Reveal(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Icon(
                    Icons.trending_up_rounded,
                    size: 20,
                    color: c.accentText,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Currently learning: ',
                          style: AppText.sansStyle(
                            size: 16,
                            color: c.ink,
                            weight: FontWeight.w700,
                            height: 1.65,
                          ),
                        ),
                        const TextSpan(
                          text:
                              'advanced clean architecture, Flutter animations and backend '
                              'development with Node.js.',
                        ),
                      ],
                    ),
                    style: AppText.body(context, color: c.ink),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
