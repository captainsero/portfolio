import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/app_typography.dart';
import 'package:portfolio/core/utils/responsive.dart';
import 'package:portfolio/core/widgets/motion/reveal.dart';
import 'package:portfolio/core/widgets/section_shell.dart';
import 'package:portfolio/data/portfolio_content.dart';

/// Work history from the résumé: one row per role, each under a hairline.
/// Desktop: period on the left, role and points on the right.
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    const roles = PortfolioContent.experience;
    return SectionShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            lead: 'Building and ',
            emphasis: 'teaching',
            trail: ' Flutter.',
            intro:
                'Freelancing on real client projects since 2025, and mentoring new Flutter '
                'developers since mid-2026.',
          ),
          SizedBox(height: context.fluid(48, 80)),
          for (var i = 0; i < roles.length; i++)
            Reveal(
              delay: AppMotion.stagger * i,
              child: _RoleRow(role: roles[i], desktop: context.isDesktop),
            ),
          Container(height: 1, color: context.colors.line),
        ],
      ),
    );
  }
}

class _RoleRow extends StatelessWidget {
  const _RoleRow({required this.role, required this.desktop});

  final ExperienceInfo role;
  final bool desktop;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    final period = Text(role.period, style: AppText.small(context));

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(role.role, style: AppText.h3(context)),
        const SizedBox(height: 6),
        Text(role.place, style: AppText.label(context, color: c.accentText)),
        const SizedBox(height: 16),
        for (final point in role.points)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Container(width: 14, height: 1.5, color: c.accent),
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(point, style: AppText.body(context))),
              ],
            ),
          ),
      ],
    );

    return Container(
      padding: EdgeInsets.symmetric(vertical: context.fluid(28, 40)),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: c.line)),
      ),
      child: desktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 280,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: period,
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(child: details),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [period, const SizedBox(height: 10), details],
            ),
    );
  }
}
