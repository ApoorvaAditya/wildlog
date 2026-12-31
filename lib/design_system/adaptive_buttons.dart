import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton, CNButtonConfig, CNSymbol;
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/design_system/ui_style.dart';
import 'package:wildlog/theme/app_theme.dart';
import 'package:wildlog/theme/theme_context.dart';

/// Visual weight of a button.
enum ButtonEmphasis {
  /// Toolbar / app bar actions.
  subtle,

  /// Secondary action.
  standard,

  /// The primary action of its area.
  prominent,

  /// Deletes something, so it is red.
  destructive,
}

/// Icon-only button: Liquid Glass on Apple platforms, a Material icon button
/// elsewhere.
///
/// [label] is required: it is the tooltip on Material and the accessibility
/// label everywhere, so an unlabeled icon button cannot be built. A `null`
/// [onPressed] disables the button (it stays visible and is announced as
/// disabled).
class AdaptiveIconButton extends StatelessWidget {
  /// Creates the button.
  const new({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.emphasis = ButtonEmphasis.standard,
    super.key,
  });

  /// The icon, in every vocabulary.
  final AppIcon icon;

  /// Localized tooltip / accessibility label.
  final String label;

  /// Called on tap; `null` disables the button.
  final VoidCallback? onPressed;

  /// Visual weight.
  final ButtonEmphasis emphasis;

  /// Point size of the symbol on Apple platforms. The system's default of
  /// 24 fills the glass button edge to edge.
  static const double appleIconSize = 17;

  @override
  Widget build(BuildContext context) => switch (UiStyle.of(context)) {
    UiStyle.apple => CNButton.icon(
      icon: CNSymbol(icon.sfSymbol, size: appleIconSize),
      semanticLabel: label,
      enabled: onPressed != null,
      onPressed: onPressed,
      tint: _appleTint(context, emphasis),
      config: _appleConfig(context, emphasis, isEnabled: onPressed != null),
    ),
    UiStyle.material => switch (emphasis) {
      ButtonEmphasis.subtle => IconButton(
        tooltip: label,
        onPressed: onPressed,
        icon: Icon(icon.material),
      ),
      ButtonEmphasis.standard => IconButton.filledTonal(
        tooltip: label,
        onPressed: onPressed,
        icon: Icon(icon.material),
      ),
      ButtonEmphasis.prominent => IconButton.filled(
        tooltip: label,
        onPressed: onPressed,
        icon: Icon(icon.material),
      ),
      ButtonEmphasis.destructive => IconButton.filledTonal(
        tooltip: label,
        onPressed: onPressed,
        style: IconButton.styleFrom(
          backgroundColor: context.colorScheme.surfaceContainerHigh,
          foregroundColor: context.colorScheme.error,
        ),
        icon: Icon(icon.material),
      ),
    },
  };
}

/// The colour of the glass. Without one, prominent glass is blue, whatever
/// the colours of the app are: the package cannot see its theme.
Color? _appleTint(BuildContext context, ButtonEmphasis emphasis) =>
    switch (emphasis) {
      ButtonEmphasis.prominent => context.colorScheme.primary,
      ButtonEmphasis.subtle ||
      ButtonEmphasis.standard ||
      ButtonEmphasis.destructive => null,
    };

// Native buttons draw their own labels; without this they use the system
// font instead of the app's.
const String _font = AppTheme.bodyFont;

CNButtonConfig _appleConfig(
  BuildContext context,
  ButtonEmphasis emphasis, {
  required bool isEnabled,
}) => switch (emphasis) {
  ButtonEmphasis.subtle ||
  ButtonEmphasis.standard => const CNButtonConfig(labelFontFamily: _font),
  // iOS picks a label that can be read on the tint, also when the button
  // is disabled. `onPrimary` fades into prominent glass in dark mode.
  ButtonEmphasis.prominent => const CNButtonConfig(
    style: .prominentGlass,
    labelFontFamily: _font,
  ),
  ButtonEmphasis.destructive => CNButtonConfig(
    // Without one, iOS dims the label of a button that is off.
    labelColor: isEnabled ? context.colorScheme.error : null,
    labelFontFamily: _font,
  ),
};

/// Text button: Liquid Glass on Apple platforms, a Material button elsewhere.
class AdaptiveButton extends StatelessWidget {
  /// Creates the button.
  const new({
    required this.label,
    required this.onPressed,
    this.emphasis = ButtonEmphasis.prominent,
    super.key,
  });

  /// Localized button text (also the accessibility label).
  final String label;

  /// Called on tap; `null` disables the button.
  final VoidCallback? onPressed;

  /// Visual weight.
  final ButtonEmphasis emphasis;

  @override
  Widget build(BuildContext context) => switch (UiStyle.of(context)) {
    UiStyle.apple => CNButton(
      label: label,
      semanticLabel: label,
      enabled: onPressed != null,
      onPressed: onPressed,
      tint: _appleTint(context, emphasis),
      config: _appleConfig(context, emphasis, isEnabled: onPressed != null),
    ),
    UiStyle.material => switch (emphasis) {
      ButtonEmphasis.subtle => TextButton(
        onPressed: onPressed,
        child: Text(label),
      ),
      ButtonEmphasis.standard => FilledButton.tonal(
        onPressed: onPressed,
        child: Text(label),
      ),
      ButtonEmphasis.prominent => FilledButton(
        onPressed: onPressed,
        child: Text(label),
      ),
      ButtonEmphasis.destructive => FilledButton.tonal(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: context.colorScheme.surfaceContainerHigh,
          foregroundColor: context.colorScheme.error,
        ),
        child: Text(label),
      ),
    },
  };
}
