import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

/// Spacing scale exposed through the theme so widgets never hard-code gaps.
///
/// Read it with `context.spacing` (see `theme_context.dart`). Every screen
/// uses the same gap for the same thing:
///
/// - [md] between the edge of the screen and its content, on both sides, and
///   inside a card;
/// - [sm] between cards, and between a heading and what it is about;
/// - [lg] above the heading of a section, and at the foot of a screen;
/// - [xs] between lines of text that belong together.
@immutable
final class AppSpacing extends ThemeExtension<AppSpacing> {
  /// Creates a spacing scale.
  const new({
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
  }) : assert(
         xs >= 0 && sm >= xs && md >= sm && lg >= md && xl >= lg,
         'Spacing must be non-negative and grow from xs to xl.',
       );

  /// Default scale on a 4-point grid.
  static const AppSpacing regular = AppSpacing(
    xs: 4,
    sm: 8,
    md: 16,
    lg: 24,
    xl: 32,
  );

  /// Extra small gap.
  final double xs;

  /// Small gap.
  final double sm;

  /// Medium gap.
  final double md;

  /// Large gap.
  final double lg;

  /// Extra large gap.
  final double xl;

  @override
  AppSpacing copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
  }) => AppSpacing(
    xs: xs ?? this.xs,
    sm: sm ?? this.sm,
    md: md ?? this.md,
    lg: lg ?? this.lg,
    xl: xl ?? this.xl,
  );

  @override
  AppSpacing lerp(covariant AppSpacing? other, double progress) {
    if (other == null) return this;
    // Curves that overshoot would extrapolate to negative gaps.
    final t = progress.clamp(0.0, 1.0);
    return AppSpacing(
      xs: lerpDouble(xs, other.xs, t) ?? xs,
      sm: lerpDouble(sm, other.sm, t) ?? sm,
      md: lerpDouble(md, other.md, t) ?? md,
      lg: lerpDouble(lg, other.lg, t) ?? lg,
      xl: lerpDouble(xl, other.xl, t) ?? xl,
    );
  }
}
