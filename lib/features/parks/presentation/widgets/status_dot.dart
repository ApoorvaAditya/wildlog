import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/l10n/park_presentation.dart';

/// A small dot in the colour of [status]. Decorative: the status is always
/// written next to it.
class StatusDot extends StatelessWidget {
  /// Creates the dot.
  const new({required this.status, this.size = 12, super.key});

  /// The status to show.
  final ParkStatus status;

  /// Diameter in logical pixels.
  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: status.color(Theme.of(context).colorScheme),
        shape: BoxShape.circle,
      ),
    ),
  );
}
