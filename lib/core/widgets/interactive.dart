import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/theme/app_colors.dart';

@immutable
class InteractionState {
  const InteractionState({
    this.hovered = false,
    this.pressed = false,
    this.focused = false,
  });

  /// Mouse is over it. Never true on touch, so hover motion is pointer-only.
  final bool hovered;

  /// Finger or button is down.
  final bool pressed;

  /// Reached with the keyboard.
  final bool focused;
}

typedef InteractionBuilder =
    Widget Function(BuildContext context, InteractionState state);

/// One base for every clickable thing on the site: hover, press and keyboard
/// focus states, Enter/Space activation, pointer cursor and semantics.
class Interactive extends StatefulWidget {
  const Interactive({
    super.key,
    required this.builder,
    required this.onTap,
    this.semanticLabel,
    this.isLink = false,
  });

  final InteractionBuilder builder;
  final VoidCallback? onTap;

  /// Read by screen readers instead of the visible content when set.
  final String? semanticLabel;
  final bool isLink;

  @override
  State<Interactive> createState() => _InteractiveState();
}

class _InteractiveState extends State<Interactive> {
  bool _hovered = false;
  bool _pressed = false;
  bool _focused = false;

  void _update({bool? hovered, bool? pressed, bool? focused}) {
    if (!mounted) return;
    setState(() {
      _hovered = hovered ?? _hovered;
      _pressed = pressed ?? _pressed;
      _focused = focused ?? _focused;
    });
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    return Semantics(
      button: enabled && !widget.isLink,
      link: widget.isLink,
      enabled: enabled,
      label: widget.semanticLabel,
      excludeSemantics: widget.semanticLabel != null,
      child: FocusableActionDetector(
        enabled: enabled,
        mouseCursor: enabled ? SystemMouseCursors.click : MouseCursor.defer,
        onShowHoverHighlight: (value) => _update(hovered: value),
        onShowFocusHighlight: (value) => _update(focused: value),
        actions: <Type, Action<Intent>>{
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              widget.onTap?.call();
              return null;
            },
          ),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: enabled ? (_) => _update(pressed: true) : null,
          onTapUp: enabled ? (_) => _update(pressed: false) : null,
          onTapCancel: enabled ? () => _update(pressed: false) : null,
          onTap: widget.onTap,
          child: widget.builder(
            context,
            InteractionState(
              hovered: _hovered,
              pressed: _pressed,
              focused: _focused,
            ),
          ),
        ),
      ),
    );
  }
}

/// The keyboard focus ring, drawn in bronze over the control's own shape.
BoxDecoration? focusRing(
  BuildContext context,
  bool focused, {
  BorderRadius? radius,
  bool circle = false,
}) {
  if (!focused) return null;
  return BoxDecoration(
    shape: circle ? BoxShape.circle : BoxShape.rectangle,
    borderRadius: circle ? null : (radius ?? BorderRadius.circular(999)),
    border: Border.all(color: context.colors.accent, width: 2),
  );
}
