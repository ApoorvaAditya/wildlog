import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoButton;
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/design_system/ui_style.dart';
import 'package:wildlog/theme/theme_context.dart';

/// A small icon button that Flutter draws on every platform, for rows of long
/// lists and for sheets: dozens of native views would scroll badly there, a
/// row that is dragged would take its native view with it, and native views
/// have trouble while a sheet moves (ADR 16). Elsewhere use
/// `AdaptiveIconButton`.
///
/// On Apple platforms it fades while pressed and has no tooltip.
class GlyphButton extends StatelessWidget {
  /// Creates the button.
  const new({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.filled = false,
    super.key,
  });

  /// The glyph.
  final AppIcon icon;

  /// What the button does, for screen readers and its tooltip.
  final String label;

  /// Called on tap.
  final VoidCallback onPressed;

  /// Whether a round ground is drawn behind the glyph, as on the close button
  /// of a sheet.
  final bool filled;

  /// Width and height of the tap target.
  static const double size = 48;

  static const double _circle = 32;

  /// How far inside the tap target the round ground of a filled button is.
  static const double filledInset = (size - _circle) / 2;

  @override
  Widget build(BuildContext context) {
    final glyph = Icon(
      icon.of(context),
      size: filled ? 18 : 22,
      color: context.colorScheme.onSurfaceVariant,
    );
    final face = SizedBox.square(
      dimension: size,
      child: Center(
        child: filled
            ? DecoratedBox(
                decoration: ShapeDecoration(
                  color: context.colorScheme.onSurface.withValues(alpha: 0.1),
                  shape: const CircleBorder(),
                ),
                child: SizedBox.square(dimension: _circle, child: glyph),
              )
            : glyph,
      ),
    );
    Widget announced(Widget child) => Semantics(
      container: true,
      button: true,
      label: label,
      onTap: onPressed,
      excludeSemantics: true,
      child: child,
    );
    return switch (UiStyle.of(context)) {
      UiStyle.apple => announced(
        CupertinoButton(
          padding: EdgeInsets.zero,
          minimumSize: const Size.square(size),
          onPressed: onPressed,
          child: face,
        ),
      ),
      UiStyle.material => Tooltip(
        message: label,
        excludeFromSemantics: true,
        child: announced(
          InkResponse(onTap: onPressed, radius: size / 2, child: face),
        ),
      ),
    };
  }
}
