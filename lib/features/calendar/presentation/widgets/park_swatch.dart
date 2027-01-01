import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/theme/park_colors.dart';
import 'package:wildlog/theme/theme_context.dart';

/// A mark in the calendar colour of [park].
class ParkSwatch extends StatelessWidget {
  /// Creates the mark.
  const new(this.park, {super.key});

  /// The park whose colour it is.
  final Park park;

  /// The side of the mark.
  static const double size = 14;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: ParkColors.of(park.id.value, context.colorScheme.brightness),
        borderRadius: BorderRadius.circular(4),
      ),
    ),
  );
}
