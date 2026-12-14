import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/constants/ima.dart';
import 'package:portfolio/core/constants/urls.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/app_typography.dart';
import 'package:portfolio/core/utils/open_link.dart';
import 'package:portfolio/core/utils/responsive.dart';
import 'package:portfolio/core/widgets/circle_icon_button.dart';
import 'package:portfolio/core/widgets/hover_link.dart';
import 'package:portfolio/core/widgets/motion/reveal.dart';
import 'package:portfolio/core/widgets/section_shell.dart';
import 'package:portfolio/presentation/widgets/copy_email_button.dart';

/// The closing band: charcoal in light mode, bone in dark mode.
/// Holds the contact details and the footer.
class ContactSection extends StatelessWidget {
  const ContactSection({super.key, required this.onBackToTop});

  final VoidCallback onBackToTop;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final desktop = context.isDesktop;
    final mobile = context.isMobile;

    final details = [
      _Detail(
        label: 'Phone',
        child: HoverLink(
          label: Urls.phoneDisplay,
          semanticLabel: 'Call ${Urls.phoneDisplay}',
          style: AppText.label(
            context,
            color: c.onInverse,
          ).copyWith(fontSize: 17),
          lineColor: c.accentOnInverse,
          onTap: () => openLink(Urls.tel),
        ),
      ),
      _Detail(
        label: 'Location',
        child: Text(
          'Ismailia, Egypt · remote worldwide',
          style: AppText.label(
            context,
            color: c.onInverse,
          ).copyWith(fontSize: 17),
        ),
      ),
      _Detail(
        label: 'Résumé',
        child: HoverLink(
          label: 'Download PDF',
          semanticLabel: 'Download résumé as PDF',
          style: AppText.label(
            context,
            color: c.onInverse,
          ).copyWith(fontSize: 17),
          lineColor: c.accentOnInverse,
          onTap: () => openLink(Urls.resume),
        ),
      ),
    ];

    return SectionShell(
      color: c.inverse,
      padding: EdgeInsets.only(top: context.fluid(88, 144), bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeading(
            lead: "Let's build something ",
            emphasis: 'together.',
            intro:
                "I'm always interested in new opportunities and exciting projects. "
                'Whether you have a project in mind or just want to connect, my inbox is open.',
            color: c.onInverse,
            emphasisColor: c.accentOnInverse,
            introColor: c.onInverseMuted,
          ),
          SizedBox(height: context.fluid(40, 64)),
          Reveal(
            delay: AppMotion.stagger * 3,
            child: Wrap(
              spacing: 20,
              runSpacing: 16,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                HoverLink(
                  label: Urls.email,
                  semanticLabel: 'Email ${Urls.email}',
                  singleLine: false,
                  style: AppText.serifStyle(
                    size: context.fluid(26, 48),
                    color: c.onInverse,
                    tracking: -0.02,
                  ),
                  lineColor: c.accentOnInverse,
                  onTap: () => openLink(Urls.mailto),
                ),
                const CopyEmailButton(),
              ],
            ),
          ),
          SizedBox(height: context.fluid(40, 56)),
          Reveal(
            type: RevealType.fade,
            delay: AppMotion.stagger * 4,
            child: Container(
              height: 1,
              color: c.onInverse.withValues(alpha: 0.16),
            ),
          ),
          const SizedBox(height: 28),
          Reveal(
            delay: AppMotion.stagger * 5,
            child: desktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      for (var i = 0; i < details.length; i++) ...[
                        if (i > 0) const SizedBox(width: 56),
                        details[i],
                      ],
                      const Spacer(),
                      const _Socials(),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final detail in details) ...[
                        detail,
                        const SizedBox(height: 20),
                      ],
                      const SizedBox(height: 8),
                      const _Socials(),
                    ],
                  ),
          ),
          SizedBox(height: context.fluid(88, 144)),
          _Footer(onBackToTop: onBackToTop, stacked: mobile),
        ],
      ),
    );
  }
}

class _Detail extends StatelessWidget {
  const _Detail({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: AppText.small(context, color: c.onInverseMuted)),
        const SizedBox(height: 6),
        child,
      ],
    );
  }
}

class _Socials extends StatelessWidget {
  const _Socials();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final links = <(String, FaIconData, String)>[
      ('GitHub', FontAwesomeIcons.github, Urls.gitHub),
      ('LinkedIn', FontAwesomeIcons.linkedin, Urls.linkedIn),
      ('Facebook', FontAwesomeIcons.facebook, Urls.facebook),
      ('Instagram', FontAwesomeIcons.instagram, Urls.instagram),
    ];

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < links.length; i++) ...[
          if (i > 0) const SizedBox(width: 10),
          CircleIconButton(
            size: 48,
            isLink: true,
            lift: true,
            semanticLabel: '${links[i].$1} profile',
            onTap: () => openLink(links[i].$3),
            color: c.onInverse,
            hoverColor: c.inverse,
            fillColor: c.onInverse.withValues(alpha: 0),
            hoverFillColor: c.onInverse,
            borderColor: c.onInverse.withValues(alpha: 0.3),
            iconBuilder: (color) => FaIcon(links[i].$2, size: 18, color: color),
          ),
        ],
      ],
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({required this.onBackToTop, required this.stacked});

  final VoidCallback onBackToTop;
  final bool stacked;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final small = AppText.small(context, color: c.onInverseMuted);

    final signature = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ExcludeSemantics(
          child: ClipOval(
            child: Image.asset(
              Ima.logo,
              width: 36,
              height: 36,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text('© ${DateTime.now().year} Yasser Samir', style: small),
      ],
    );

    final trailing = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Built with Flutter', style: small),
        const SizedBox(width: 24),
        HoverLink(
          label: 'Back to top',
          style: AppText.small(context, color: c.onInverse),
          lineColor: c.accentOnInverse,
          onTap: onBackToTop,
        ),
      ],
    );

    return Container(
      padding: const EdgeInsets.only(top: 24),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: c.onInverse.withValues(alpha: 0.16)),
        ),
      ),
      child: stacked
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [signature, const SizedBox(height: 16), trailing],
            )
          : Row(children: [signature, const Spacer(), trailing]),
    );
  }
}
