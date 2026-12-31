import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/l10n/park_presentation.dart';

/// A park's status as a shape as well as a colour, so the map reads in
/// sunlight, in greyscale and for colour-blind eyes:
///
/// - completed: a solid disc;
/// - mostly complete: a disc with a quarter cut out;
/// - need to go back: a ring with a centre dot;
/// - not visited: a small hollow dot.
///
/// Decorative: the status is always written next to it or in a label.
class StatusMark extends StatelessWidget {
  /// Creates the mark.
  const new({required this.status, this.size = 14, super.key});

  /// The status to show.
  final ParkStatus status;

  /// Width and height in logical pixels.
  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: CustomPaint(
      size: Size.square(size),
      painter: StatusMarkPainter(
        status: status,
        color: status.color(Theme.of(context).colorScheme),
      ),
    ),
  );
}

/// Paints one status mark filling its canvas. Shared by [StatusMark] and the
/// map, which draws marks at points with [paintAt].
class StatusMarkPainter extends CustomPainter {
  /// Creates the painter.
  const new({required this.status, required this.color});

  /// The status to draw.
  final ParkStatus status;

  /// Its colour.
  final Color color;

  @override
  void paint(Canvas canvas, Size size) =>
      paintAt(canvas, size.center(Offset.zero), size.shortestSide / 2);

  /// Draws the mark centred on [center] with [radius].
  void paintAt(Canvas canvas, Offset center, double radius) {
    final fill = Paint()..color = color;
    switch (status) {
      case ParkStatus.completed:
        canvas.drawCircle(center, radius, fill);
      case ParkStatus.mostlyComplete:
        // Three quarters, open at the top right.
        canvas.drawArc(
          Rect.fromCircle(center: center, radius: radius),
          0,
          math.pi * 1.5,
          true,
          fill,
        );
      case ParkStatus.needToGoBack:
        canvas
          ..drawCircle(
            center,
            radius * 0.8,
            Paint()
              ..color = color
              ..style = PaintingStyle.stroke
              ..strokeWidth = radius * 0.32,
          )
          ..drawCircle(center, radius * 0.28, fill);
      case ParkStatus.notVisited:
        canvas.drawCircle(
          center,
          radius * 0.45,
          Paint()
            ..color = color
            ..style = PaintingStyle.stroke
            ..strokeWidth = math.max(1, radius * 0.18),
        );
    }
  }

  @override
  bool shouldRepaint(StatusMarkPainter oldDelegate) =>
      oldDelegate.status != status || oldDelegate.color != color;
}
