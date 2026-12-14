import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/constants/urls.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/app_typography.dart';
import 'package:portfolio/core/utils/responsive.dart';
import 'package:portfolio/core/widgets/circle_icon_button.dart';
import 'package:portfolio/core/widgets/hover_link.dart';
import 'package:portfolio/core/widgets/motion/reveal.dart';

const List<String> _sections = [
  'About',
  'Experience',
  'Work',
  'Skills',
  'Contact',
];

/// Full-screen menu for phones. Fades and settles in; links rise in sequence.
Future<void> showMobileMenu(
  BuildContext context, {
  required int active,
  required ValueChanged<int> onNavigate,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close menu',
    barrierColor: Colors.transparent,
    transitionDuration: const Duration(milliseconds: 320),
    pageBuilder: (dialogContext, animation, secondaryAnimation) => _MobileMenu(
      active: active,
      onSelect: (index) {
        Navigator.of(dialogContext).pop();
        onNavigate(index);
      },
      onClose: () => Navigator.of(dialogContext).pop(),
    ),
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: AppMotion.easeOut,
        reverseCurve: AppMotion.easeOut.flipped,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, -0.03),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

class _MobileMenu extends StatelessWidget {
  const _MobileMenu({
    required this.active,
    required this.onSelect,
    required this.onClose,
  });

  final int active;
  final ValueChanged<int> onSelect;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Material(
      color: c.background,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: context.gutter),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 64,
                child: Row(
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          const TextSpan(text: 'Yasser Samir'),
                          TextSpan(
                            text: '.',
                            style: TextStyle(color: c.accent),
                          ),
                        ],
                      ),
                      style: AppText.serifStyle(
                        size: 22,
                        color: c.ink,
                        weight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    CircleIconButton(
                      semanticLabel: 'Close menu',
                      onTap: onClose,
                      iconBuilder: (color) =>
                          Icon(Icons.close_rounded, size: 22, color: color),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 48),
              for (var i = 0; i < _sections.length; i++)
                Reveal(
                  delay: AppMotion.stagger * (i + 1),
                  duration: const Duration(milliseconds: 520),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: HoverLink(
                      label: _sections[i],
                      active: i == active,
                      style: AppText.h2(context),
                      onTap: () => onSelect(i),
                    ),
                  ),
                ),
              const Spacer(),
              Reveal(
                delay: AppMotion.stagger * 6,
                child: Text(Urls.email, style: AppText.small(context)),
              ),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
}
