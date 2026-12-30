import 'package:material_ui/material_ui.dart';

/// Wildlog's palette: a ranger's field map at dusk. Spruce ground that gets
/// a step lighter as things rise, bone text, and one blaze orange for action
/// and finished parks. Screens read colours from the theme's `ColorScheme`,
/// which `AppTheme` builds from these; only `AppTheme` and the globe, which
/// has no theme of its own, read them directly.
abstract final class FieldColors {
  /// Space behind the globe, which is always at night.
  static const Color space = Color(0xFF000000);

  /// No paint at all, such as the middle of a ring on the globe.
  static const Color clear = Color(0x00000000);

  /// The ground.
  static const Color spruce = Color(0xFF0E2A1F);

  /// Sheets and bars, one step up.
  static const Color fir = Color(0xFF143726);

  /// Cards.
  static const Color moss = Color(0xFF1D4A34);

  /// Borders and contour ink.
  static const Color ridge = Color(0xFF2C6248);

  /// Text, and the ground of the daylight theme.
  static const Color bone = Color(0xFFF2EDDF);

  /// Secondary text.
  static const Color lichen = Color(0xFFB8C7B0);

  /// The one action colour, and the mark of a finished park.
  static const Color blaze = Color(0xFFFF6A2B);

  /// Text on blaze.
  static const Color ember = Color(0xFF2A0D00);

  /// Parks to go back to, and links.
  static const Color glacier = Color(0xFF8FE0D8);

  /// Held back for milestones.
  static const Color sun = Color(0xFFFFD166);
}
