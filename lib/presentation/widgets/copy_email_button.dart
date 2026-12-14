import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:portfolio/core/constants/app_motion.dart';
import 'package:portfolio/core/constants/urls.dart';
import 'package:portfolio/core/theme/app_colors.dart';
import 'package:portfolio/core/theme/app_typography.dart';
import 'package:portfolio/core/widgets/interactive.dart';

/// "Copy" pill next to the email. Copies it and confirms with a tick for
/// two seconds. Styled for the inverse Contact band.
class CopyEmailButton extends StatefulWidget {
  const CopyEmailButton({super.key});

  @override
  State<CopyEmailButton> createState() => _CopyEmailButtonState();
}

class _CopyEmailButtonState extends State<CopyEmailButton> {
  bool _copied = false;
  Timer? _reset;

  Future<void> _copy() async {
    await Clipboard.setData(const ClipboardData(text: Urls.email));
    if (!mounted) return;
    setState(() => _copied = true);
    _reset?.cancel();
    _reset = Timer(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  void dispose() {
    _reset?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Interactive(
      onTap: _copy,
      semanticLabel: _copied ? 'Email copied' : 'Copy email address',
      builder: (context, state) {
        final c = context.colors;
        final radius = BorderRadius.circular(999);
        return AnimatedScale(
          scale: state.pressed ? 0.96 : 1,
          duration: AppMotion.press,
          curve: AppMotion.easeOut,
          child: AnimatedContainer(
            duration: AppMotion.hover,
            curve: AppMotion.easeOut,
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            decoration: BoxDecoration(
              borderRadius: radius,
              color: c.onInverse.withValues(alpha: state.hovered ? 0.1 : 0),
              border: Border.all(color: c.onInverse.withValues(alpha: 0.3)),
            ),
            foregroundDecoration: focusRing(
              context,
              state.focused,
              radius: radius,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedSwitcher(
                  duration: AppMotion.hover,
                  switchInCurve: AppMotion.easeOut,
                  switchOutCurve: AppMotion.easeOut,
                  transitionBuilder: (child, animation) => ScaleTransition(
                    scale: Tween<double>(begin: 0.8, end: 1).animate(animation),
                    child: FadeTransition(opacity: animation, child: child),
                  ),
                  child: Icon(
                    _copied ? Icons.check_rounded : Icons.content_copy_rounded,
                    key: ValueKey<bool>(_copied),
                    size: 16,
                    color: _copied ? c.accentOnInverse : c.onInverse,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  _copied ? 'Copied' : 'Copy',
                  style: AppText.label(context, color: c.onInverse),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
