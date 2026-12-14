import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/app_typography.dart';
import 'package:portfolio/core/utils/responsive.dart';
import 'package:portfolio/core/widgets/motion/reveal.dart';
import 'package:portfolio/core/widgets/section_shell.dart';
import 'package:portfolio/data/portfolio_content.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    const heading = SectionHeading(
      lead: 'Seamless apps, ',
      emphasis: 'clean code.',
    );
    final body = _AboutBody(desktop: context.isDesktop);

    return SectionShell(
      child: context.isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(flex: 5, child: heading),
                const SizedBox(width: 64),
                Expanded(flex: 7, child: body),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [heading, const SizedBox(height: 32), body],
            ),
    );
  }
}

class _AboutBody extends StatelessWidget {
  const _AboutBody({required this.desktop});

  final bool desktop;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final principles = PortfolioContent.principles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Reveal(
          child: Text(
            "I'm a Flutter developer with over a year of freelance work behind me, designing, "
            'building and delivering responsive apps for mobile, web and desktop, from first idea to deployment.',
            style: AppText.bodyLarge(context, color: c.ink),
          ),
        ),
        const SizedBox(height: 18),
        Reveal(
          delay: AppMotion.stagger,
          child: Text(
            'I work in Dart and Flutter with Clean Architecture and BLoC, backed by Supabase, '
            'REST APIs, Hive and SQLite, and I care about code that stays clean and easy to maintain.',
            style: AppText.bodyLarge(context),
          ),
        ),
        SizedBox(height: context.fluid(40, 56)),
        for (var i = 0; i < principles.length; i++)
          Reveal(
            delay: AppMotion.stagger * (i + 2),
            child: _PrincipleRow(principle: principles[i], desktop: desktop),
          ),
        Container(height: 1, color: c.line),
        const SizedBox(height: 28),
        for (var i = 0; i < PortfolioContent.facts.length; i++)
          Reveal(
            delay: AppMotion.stagger * (5 + i),
            distance: 14,
            child: _FactRow(fact: PortfolioContent.facts[i], desktop: desktop),
          ),
      ],
    );
  }
}

class _PrincipleRow extends StatelessWidget {
  const _PrincipleRow({required this.principle, required this.desktop});

  final PrincipleInfo principle;
  final bool desktop;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final title = Text(principle.title, style: AppText.h4(context));
    final text = Text(principle.text, style: AppText.body(context));

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 22),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: c.line)),
      ),
      child: desktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 220, child: title),
                const SizedBox(width: 24),
                Expanded(child: text),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [title, const SizedBox(height: 8), text],
            ),
    );
  }
}

class _FactRow extends StatelessWidget {
  const _FactRow({required this.fact, required this.desktop});

  final FactInfo fact;
  final bool desktop;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final label = Text(fact.label, style: AppText.small(context));
    final value = Text(fact.value, style: AppText.body(context, color: c.ink));
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: desktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 220,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: label,
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(child: value),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [label, const SizedBox(height: 2), value],
            ),
    );
  }
}
