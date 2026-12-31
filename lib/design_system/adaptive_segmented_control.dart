import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNSegmentedControl, PlatformVersion;
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/ui_style.dart';
import 'package:wildlog/theme/app_theme.dart';

/// Single choice among the values of an enum: a native (Liquid Glass)
/// segmented control on Apple platforms, a Material `SegmentedButton`
/// elsewhere.
///
/// Typed over the enum itself, so labels and callbacks work with real values,
/// never indices. Pass `MyEnum.values` as [values]; [selected] must be one of
/// them (asserted), which `MyEnum.values` always guarantees.
class AdaptiveSegmentedControl<T extends Enum> extends StatelessWidget {
  /// Creates the control for every value in [values] (pass `MyEnum.values`).
  new({
    required this.values,
    required this.selected,
    required this.labelOf,
    required this.semanticLabel,
    required this.onChanged,
    super.key,
  }) : assert(values.contains(selected), 'selected must be in values');

  /// All values of the enum, in display order.
  final List<T> values;

  /// The selected value.
  final T selected;

  /// Localized segment label for a value.
  final String Function(T value) labelOf;

  /// Localized accessibility label for the whole control.
  final String semanticLabel;

  /// Called with the newly selected value.
  final ValueChanged<T> onChanged;

  /// Native controls are 32pt. The package's Cupertino fallback (iOS < 26)
  /// needs 48pt or it overflows at the default height. Mirrors the
  /// package's own native-vs-fallback decision.
  static double get _appleHeight {
    // Both checks run every time (no short-circuit), so tests on any host
    // cover them.
    final onApple =
        defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;
    final native = PlatformVersion.shouldUseNativeControls;
    return appleHeight(nativeControls: native && onApple);
  }

  /// The control height for native glass ([nativeControls]) or the fallback.
  @visibleForTesting
  static double appleHeight({required bool nativeControls}) =>
      nativeControls ? 32 : 48;

  @override
  Widget build(BuildContext context) => switch (UiStyle.of(context)) {
    UiStyle.apple => CNSegmentedControl(
      labels: [for (final value in values) labelOf(value)],
      height: _appleHeight,
      // The native control draws its own labels in the system font
      // otherwise.
      labelFontFamily: AppTheme.bodyFont,
      selectedLabelFontFamily: AppTheme.bodyFont,
      selectedIndex: values.indexOf(selected),
      semanticLabel: semanticLabel,
      onValueChanged: (index) => onChanged(values[index]),
    ),
    UiStyle.material => Semantics(
      label: semanticLabel,
      container: true,
      child: SegmentedButton<T>(
        segments: [
          for (final value in values)
            ButtonSegment(value: value, label: Text(labelOf(value))),
        ],
        selected: {selected},
        showSelectedIcon: false,
        onSelectionChanged: (selection) => onChanged(selection.single),
      ),
    ),
  };
}
