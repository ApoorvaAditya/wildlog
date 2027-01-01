import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/theme/theme_context.dart';

/// A small icon button that Flutter draws on every platform, for rows of long
/// lists: dozens of native views would scroll badly there, and a row that is
/// dragged would take its native view with it. Elsewhere use
/// `AdaptiveIconButton`.
class GlyphButton extends StatelessWidget {
  /// Creates the button.
  const new({
    required this.icon,
    required this.label,
    required this.onPressed,
    super.key,
  });

  /// The glyph.
  final AppIcon icon;

  /// What the button does, for screen readers and its tooltip.
  final String label;

  /// Called on tap.
  final VoidCallback onPressed;

  /// Width and height of the tap target.
  static const double size = 48;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: label,
    excludeFromSemantics: true,
    child: Semantics(
      container: true,
      button: true,
      label: label,
      onTap: onPressed,
      excludeSemantics: true,
      child: InkResponse(
        onTap: onPressed,
        radius: size / 2,
        child: SizedBox.square(
          dimension: size,
          child: Icon(
            icon.of(context),
            size: 22,
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    ),
  );
}
