import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/app_typography.dart';
import 'package:portfolio/core/utils/open_link.dart';
import 'package:portfolio/core/utils/responsive.dart';
import 'package:portfolio/core/widgets/hover_link.dart';
import 'package:portfolio/core/widgets/motion/parallax_image.dart';
import 'package:portfolio/core/widgets/motion/reveal.dart';
import 'package:portfolio/data/portfolio_content.dart';

/// One project: a large screenshot and its story, side by side on desktop
/// (alternating sides), stacked on smaller screens.
///
/// Motion: the screenshot uncovers from the bottom when it scrolls in, then
/// drifts inside its frame as you scroll; hovering the row zooms it 3%.
/// When the project has a repository, the screenshot and the
/// "View on GitHub" link both open it.
class ProjectRow extends StatefulWidget {
  const ProjectRow({super.key, required this.project, this.reversed = false});

  final ProjectInfo project;
  final bool reversed;

  @override
  State<ProjectRow> createState() => _ProjectRowState();
}

class _ProjectRowState extends State<ProjectRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final project = widget.project;
    final repo = project.repoUrl;
    final radius = BorderRadius.circular(context.isMobile ? 16 : 22);

    Widget image = Reveal(
      type: RevealType.curtain,
      duration: const Duration(milliseconds: 1100),
      child: Container(
        foregroundDecoration: BoxDecoration(
          borderRadius: radius,
          border: Border.all(color: c.line),
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: AnimatedScale(
            scale: _hovered ? 1.03 : 1,
            duration: const Duration(milliseconds: 600),
            curve: AppMotion.easeOut,
            child: ParallaxImage(
              asset: project.image,
              semanticLabel: '${project.title} screenshot',
            ),
          ),
        ),
      ),
    );

    // Mouse shortcut to the repo. Keyboard and screen-reader users get the
    // "View on GitHub" link instead, so this stays out of the focus order.
    if (repo != null) {
      image = MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(onTap: () => openLink(repo), child: image),
      );
    }

    final text = _ProjectText(project: project);

    final Widget layout;
    if (context.isDesktop) {
      final imageSlot = Expanded(flex: 7, child: image);
      final textSlot = Expanded(flex: 5, child: text);
      layout = Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: widget.reversed
            ? [textSlot, const SizedBox(width: 64), imageSlot]
            : [imageSlot, const SizedBox(width: 64), textSlot],
      );
    } else {
      layout = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [image, const SizedBox(height: 28), text],
      );
    }

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: layout,
    );
  }
}

class _ProjectText extends StatelessWidget {
  const _ProjectText({required this.project});

  final ProjectInfo project;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final repo = project.repoUrl;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Reveal(
          type: RevealType.mask,
          child: Text(project.title, style: AppText.h3(context)),
        ),
        const SizedBox(height: 8),
        Reveal(
          delay: AppMotion.stagger,
          child: Text(
            project.kind,
            style: AppText.small(context, color: c.accentText),
          ),
        ),
        const SizedBox(height: 18),
        Reveal(
          delay: AppMotion.stagger * 2,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Text(project.summary, style: AppText.body(context)),
          ),
        ),
        const SizedBox(height: 16),
        for (var i = 0; i < project.features.length; i++)
          Reveal(
            delay: AppMotion.stagger * (3 + i),
            distance: 14,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Container(width: 14, height: 1.5, color: c.accent),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      project.features[i],
                      style: AppText.body(context, color: c.ink),
                    ),
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 22),
        Reveal(
          delay: AppMotion.stagger * (3 + project.features.length),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final tech in project.tech)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: c.line),
                  ),
                  child: Text(tech, style: AppText.small(context)),
                ),
            ],
          ),
        ),
        if (repo != null) ...[
          const SizedBox(height: 24),
          Reveal(
            delay: AppMotion.stagger * (4 + project.features.length),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                FaIcon(FontAwesomeIcons.github, size: 16, color: c.ink),
                const SizedBox(width: 10),
                HoverLink(
                  label: 'View on GitHub',
                  semanticLabel: 'View ${project.title} on GitHub',
                  style: AppText.label(context),
                  onTap: () => openLink(repo),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
