import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoTextThemeData, CupertinoThemeData;
import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/ui_style.dart';
import 'package:wildlog/theme/app_spacing.dart';
import 'package:wildlog/theme/field_colors.dart';

/// Single source of truth for the app's look on every platform.
///
/// - Colours are Wildlog's field palette ([FieldColors]): spruce ground and
///   blaze orange in the dark theme, which is the app's own look, and a
///   daylight version on bone paper. Roles the palette does not name come
///   from `ColorScheme.fromSeed` with blaze as the seed.
/// - Type: Zilla Slab (sign lettering) for display and headline styles,
///   Overpass for everything read, Overpass Mono for `labelMedium` (dates,
///   miles, coordinates). The fonts are bundled, so they work offline.
/// - Page transitions, scrollbars and tap-target sizes stay Flutter's
///   platform-aware defaults; `VisualDensity.adaptivePlatformDensity` makes
///   desktop and web denser.
/// - High-contrast variants are provided for the OS accessibility setting.
abstract final class AppTheme {
  /// Seed for the colour roles the palette does not set.
  static const Color seedColor = FieldColors.blaze;

  /// Display and headline font.
  static const String slabFont = 'ZillaSlab';

  /// Body and label font.
  static const String bodyFont = 'Overpass';

  /// Font for numbers that line up: dates, miles, coordinates.
  static const String monoFont = 'OverpassMono';

  /// The script of old park signs, for the lettering under a park's name.
  static const String scriptFont = 'Yellowtail';

  /// Daylight theme.
  static ThemeData light() => _build(Brightness.light);

  /// The field theme: spruce and blaze.
  static ThemeData dark() => _build(Brightness.dark);

  /// Daylight theme used when the OS requests high contrast.
  static ThemeData highContrastLight() =>
      _build(Brightness.light, highContrast: true);

  /// Field theme used when the OS requests high contrast.
  static ThemeData highContrastDark() =>
      _build(Brightness.dark, highContrast: true);

  /// The theme inside the visit permit: dark ink on light paper, whatever
  /// the theme around it ([outer]) is. The paper is bone on the dark ground,
  /// and whiter than the bone ground in daylight, so that it still reads as a
  /// ticket. `primaryContainer` is full blaze, for the rating peaks and the
  /// switches that are on; `primary` stays the deeper shade that text needs.
  static ThemeData ticket(ThemeData outer, {required bool highContrast}) {
    final base = _build(Brightness.light, highContrast: highContrast);
    final scheme = base.colorScheme.copyWith(
      surface: switch (outer.brightness) {
        Brightness.dark => FieldColors.bone,
        Brightness.light => const Color(0xFFFFFDF7),
      },
      primaryContainer: FieldColors.blaze,
      onPrimaryContainer: FieldColors.ember,
    );
    return base.copyWith(
      platform: outer.platform,
      visualDensity: outer.visualDensity,
      colorScheme: scheme,
      chipTheme: ChipThemeData(
        backgroundColor: scheme.onSurface.withValues(alpha: 0.08),
        disabledColor: scheme.onSurface.withValues(alpha: 0.04),
        side: BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  /// The colours of a stamp stuck on a page of brightness [page]: paper and
  /// ink of the other brightness, so bone on the field theme and spruce in
  /// daylight.
  static ColorScheme stampColors(
    Brightness page, {
    required bool highContrast,
  }) => _colors(switch (page) {
    Brightness.dark => Brightness.light,
    Brightness.light => Brightness.dark,
  }, highContrast: highContrast);

  /// The colours of an earned milestone's patch. It is a thing, like the
  /// stamp, so it looks the same whatever the theme.
  static final ColorScheme patchColors = _colors(
    Brightness.dark,
    highContrast: false,
  );

  /// Status bar icons that show on a ground of the theme's [brightness].
  static SystemUiOverlayStyle overlayStyle(Brightness brightness) =>
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        // iOS is told what the ground is, Android what the icons are.
        statusBarBrightness: brightness,
        statusBarIconBrightness: switch (brightness) {
          Brightness.light => Brightness.dark,
          Brightness.dark => Brightness.light,
        },
      );

  static ThemeData _build(Brightness brightness, {bool highContrast = false}) {
    final colorScheme = _colors(brightness, highContrast: highContrast);
    final base = ThemeData(
      colorScheme: colorScheme,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      fontFamily: bodyFont,
      // Nothing ripples on Apple platforms: what is pressed is highlighted.
      splashFactory: switch (UiStyle.forPlatform(defaultTargetPlatform)) {
        UiStyle.apple => NoSplash.splashFactory,
        UiStyle.material => null,
      },
      extensions: const [AppSpacing.regular],
    );
    return base.copyWith(
      // Screens are drawn over ContourBackdrop, which paints the surface.
      scaffoldBackgroundColor: Colors.transparent,
      // Cupertino widgets (menus, pickers) take their text from here, not
      // from [ThemeData.fontFamily], and fall back to the system font.
      cupertinoOverrideTheme: CupertinoThemeData(
        textTheme: CupertinoTextThemeData(
          textStyle: TextStyle(
            fontFamily: bodyFont,
            fontSize: 17,
            color: colorScheme.onSurface,
          ),
          actionTextStyle: TextStyle(
            fontFamily: bodyFont,
            fontSize: 17,
            color: colorScheme.primary,
          ),
        ),
      ),
      textTheme: _text(base.textTheme),
      appBarTheme: AppBarTheme(
        // The contour lines run on under the bar.
        backgroundColor: Colors.transparent,
        // Without it the bar takes its transparent background for a dark one
        // and draws white status bar icons on the light theme.
        systemOverlayStyle: overlayStyle(colorScheme.brightness),
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: base.textTheme.titleLarge?.copyWith(
          fontFamily: slabFont,
          fontWeight: FontWeight.w700,
          // The text theme has no sizes until a screen is built, so without
          // one the title falls back to 14.
          fontSize: 22,
          color: colorScheme.onSurface,
        ),
      ),
    );
  }

  static ColorScheme _colors(
    Brightness brightness, {
    required bool highContrast,
  }) {
    final seeded = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: brightness,
      contrastLevel: highContrast ? 1 : 0,
    );
    return switch (brightness) {
      Brightness.dark => seeded.copyWith(
        primary: FieldColors.blaze,
        onPrimary: FieldColors.ember,
        secondary: FieldColors.glacier,
        onSecondary: FieldColors.spruce,
        tertiary: FieldColors.sun,
        onTertiary: FieldColors.spruce,
        surface: FieldColors.spruce,
        onSurface: FieldColors.bone,
        onSurfaceVariant: highContrast ? FieldColors.bone : FieldColors.lichen,
        surfaceContainerLowest: const Color(0xFF0A1F17),
        surfaceContainerLow: FieldColors.fir,
        surfaceContainer: FieldColors.fir,
        surfaceContainerHigh: FieldColors.moss,
        surfaceContainerHighest: FieldColors.moss,
        outline: highContrast ? FieldColors.lichen : FieldColors.ridge,
        outlineVariant: FieldColors.ridge,
      ),
      // Blaze and glacier are too light to read on bone, so daylight uses
      // deeper shades of the same hues.
      Brightness.light => seeded.copyWith(
        primary: highContrast
            ? const Color(0xFF7A2700)
            : const Color(0xFFA83A06),
        onPrimary: Colors.white,
        secondary: highContrast
            ? const Color(0xFF0B4440)
            : const Color(0xFF17625B),
        onSecondary: Colors.white,
        tertiary: const Color(0xFF7A5900),
        onTertiary: Colors.white,
        surface: FieldColors.bone,
        onSurface: FieldColors.spruce,
        onSurfaceVariant: highContrast
            ? FieldColors.spruce
            : const Color(0xFF3F5A4A),
        surfaceContainerLowest: const Color(0xFFFBF8F0),
        surfaceContainerLow: const Color(0xFFECE6D5),
        surfaceContainer: const Color(0xFFE6DFCC),
        surfaceContainerHigh: const Color(0xFFDFD8C3),
        surfaceContainerHighest: const Color(0xFFD8D0B9),
        outline: highContrast ? FieldColors.spruce : const Color(0xFF6E8577),
        outlineVariant: const Color(0xFFB9C2B0),
      ),
    };
  }

  static TextStyle? _slab(TextStyle? style, {double? height}) =>
      style?.copyWith(
        fontFamily: slabFont,
        fontWeight: FontWeight.w700,
        height: height,
      );

  static TextTheme _text(TextTheme base) => base.copyWith(
    displayLarge: _slab(base.displayLarge, height: 0.95),
    displayMedium: _slab(base.displayMedium, height: 0.95),
    displaySmall: _slab(base.displaySmall, height: 1),
    headlineLarge: _slab(base.headlineLarge, height: 1.05),
    headlineMedium: _slab(base.headlineMedium, height: 1.05),
    headlineSmall: _slab(base.headlineSmall, height: 1.05),
    titleMedium: base.titleMedium?.copyWith(
      fontWeight: FontWeight.w800,
      fontVariations: const [FontVariation('wght', 800)],
    ),
    labelMedium: base.labelMedium?.copyWith(
      fontFamily: monoFont,
      fontWeight: FontWeight.w500,
      fontVariations: const [FontVariation('wght', 500)],
    ),
  );
}
