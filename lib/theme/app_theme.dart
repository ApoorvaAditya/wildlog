import 'package:material_ui/material_ui.dart';
import 'package:template/theme/app_spacing.dart';

/// Single source of truth for the app's look on every platform.
///
/// - Colours come from one seed via `ColorScheme.fromSeed` (Material 3).
/// - Typography, page transitions, app bar title alignment, scrollbars and
///   tap-target sizes are left to Flutter's platform-aware defaults, so iOS,
///   Android, desktop and web each get native-feeling behaviour.
/// - `VisualDensity.adaptivePlatformDensity` makes desktop and web denser.
/// - High-contrast variants are provided for the OS accessibility setting.
abstract final class AppTheme {
  /// Brand seed colour. Change this to re-skin the whole app.
  static const Color seedColor = Color(0xFF3F51B5);

  /// Light theme.
  static ThemeData light() => _build(Brightness.light);

  /// Dark theme.
  static ThemeData dark() => _build(Brightness.dark);

  /// Light theme used when the OS requests high contrast.
  static ThemeData highContrastLight() =>
      _build(Brightness.light, highContrast: true);

  /// Dark theme used when the OS requests high contrast.
  static ThemeData highContrastDark() =>
      _build(Brightness.dark, highContrast: true);

  static ThemeData _build(Brightness brightness, {bool highContrast = false}) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: brightness,
      contrastLevel: highContrast ? 1 : 0,
    );
    return ThemeData(
      colorScheme: colorScheme,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      extensions: const [AppSpacing.regular],
    );
  }
}
