import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/l10n/park_presentation.dart';
import 'package:wildlog/theme/field_colors.dart';

/// How a park's dot looks on the globe, which is always at night: a solid
/// dot for completed, half filled for mostly complete, a ring for need to
/// go back and a small faint ring for not visited, like its status mark.
typedef ParkDotLook = ({
  Color fill,
  Color line,

  /// In logical pixels.
  double lineWidth,

  /// In logical pixels, where the globe draws dots by size on screen.
  double radius,

  /// Higher lies above lower.
  int order,
});

/// The look of a park with [status], in the colours of [night], a dark
/// colour scheme.
ParkDotLook parkDotLook(ParkStatus status, ColorScheme night) {
  final color = status.color(night);
  return switch (status) {
    ParkStatus.completed => (
      fill: color,
      line: color,
      lineWidth: 1.5,
      radius: 6,
      order: 3,
    ),
    ParkStatus.mostlyComplete => (
      fill: color.withValues(alpha: 0.5),
      line: color,
      lineWidth: 2,
      radius: 6,
      order: 2,
    ),
    ParkStatus.needToGoBack => (
      fill: FieldColors.clear,
      line: color,
      lineWidth: 2.5,
      radius: 6,
      order: 1,
    ),
    ParkStatus.notVisited => (
      fill: FieldColors.clear,
      line: color.withValues(alpha: 0.8),
      lineWidth: 1.2,
      radius: 4,
      order: 0,
    ),
  };
}
