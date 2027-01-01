import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// The paper of a stamp: a rectangle with half holes bitten out of its
/// edges, filling the canvas.
class PerforatedPaperPainter extends CustomPainter {
  /// Creates the painter, filling with [color].
  const new({required this.color});

  /// The paper's colour.
  final Color color;

  /// Radius of a hole.
  static const double hole = 3;

  /// About how far apart the holes are; each side takes a whole number of
  /// them, so the corners match.
  static const double pitch = 10;

  /// The outline of the paper of [size].
  static Path outline(Size size) {
    final path = Path()..moveTo(0, 0);
    final corners = [
      Offset(size.width, 0),
      Offset(size.width, size.height),
      Offset(0, size.height),
      Offset.zero,
    ];
    var from = Offset.zero;
    for (final to in corners) {
      final length = (to - from).distance;
      final count = math.max(1, (length / pitch).round());
      final along = length == 0 ? Offset.zero : (to - from) / length;
      for (var i = 0; i < count; i++) {
        final middle = from + along * ((i + 0.5) * length / count);
        final start = middle - along * hole;
        final end = middle + along * hole;
        path
          ..lineTo(start.dx, start.dy)
          ..arcToPoint(
            end,
            radius: const Radius.circular(hole),
            clockwise: false,
          );
      }
      path.lineTo(to.dx, to.dy);
      from = to;
    }
    return path..close();
  }

  @override
  void paint(Canvas canvas, Size size) =>
      canvas.drawPath(outline(size), Paint()..color = color);

  @override
  bool shouldRepaint(PerforatedPaperPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// An empty place in the album: a dashed, rounded outline.
class DashedPlacePainter extends CustomPainter {
  /// Creates the painter, drawing in [color].
  const new({required this.color, required this.radius});

  /// The colour of the dashes.
  final Color color;

  /// How round the corners are.
  final double radius;

  static const double _dash = 4;
  static const double _gap = 3;

  @override
  void paint(Canvas canvas, Size size) {
    final ink = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = color;
    final outline = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          (Offset.zero & size).deflate(0.5),
          Radius.circular(radius),
        ),
      );
    for (final metric in outline.computeMetrics()) {
      for (var at = 0.0; at < metric.length; at += _dash + _gap) {
        canvas.drawPath(metric.extractPath(at, at + _dash), ink);
      }
    }
  }

  @override
  bool shouldRepaint(DashedPlacePainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}

/// The knock of a stamp on the page: an outline that runs out from the edges
/// of the canvas and is gone at the end.
class StampRingPainter extends CustomPainter {
  /// Creates the painter, drawing in [color] around corners of [radius].
  const new({
    required this.color,
    required this.radius,
    required this.progress,
  });

  /// The colour of the ring as it starts.
  final Color color;

  /// How round the corners are.
  final double radius;

  /// How far it has run, from 0 to 1. Nothing is drawn at either end.
  final double progress;

  /// How far outside the canvas the ring ends.
  static const double reach = 12;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0 || progress >= 1) return;
    final spread = reach * progress;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        (Offset.zero & size).inflate(spread),
        Radius.circular(radius + spread),
      ),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3 * (1 - progress)
        ..color = color.withValues(alpha: 0.5 * (1 - progress)),
    );
  }

  @override
  bool shouldRepaint(StampRingPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.color != color ||
      oldDelegate.radius != radius;
}
