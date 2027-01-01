import 'dart:math' as math;

import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';

/// The round postmark of the passport page: two rings, [top] lettered along
/// the upper one and [bottom], if there is one, along the lower one, with a
/// star at either side.
class PostmarkPainter extends CustomPainter {
  /// Creates the painter, lettering in [style], whose colour is the ink.
  const new({
    required this.top,
    required this.bottom,
    required this.style,
    required this.ink,
  });

  /// Read from outside, along the top.
  final String top;

  /// Read from inside, along the bottom.
  final Option<String> bottom;

  /// The lettering at the size of a postmark [size] across.
  final TextStyle style;

  /// The colour of rings and stars.
  final Color ink;

  /// The width the measures below are for; others scale with it.
  static const double size = 160;

  /// The widest an arc of lettering gets, which clears the stars.
  static const double maxSweep = math.pi * 5 / 6;

  static const double _spacing = 2.2;

  /// How much smaller lettering `length` long is drawn, to stay within
  /// [maxSweep] on a ring of `radius`. Never larger than it is.
  static double fitOf(double length, double radius) =>
      length <= maxSweep * radius ? 1 : maxSweep * radius / length;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final outer = size.width / 2;
    final scale = size.width / PostmarkPainter.size;
    final middle = outer - 13.5 * scale;
    Paint pen(double width) => Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width * scale
      ..color = ink;
    canvas
      ..drawCircle(center, outer - 1.5 * scale, pen(3))
      ..drawCircle(center, outer - 26 * scale, pen(1.25));
    _arc(canvas, center, middle, top, scale, isTop: true);
    if (bottom case Some(:final value)) {
      _arc(canvas, center, middle, value, scale, isTop: false);
    }
    for (final side in const [-1, 1]) {
      _star(canvas, center + Offset(side * middle, 0), 5 * scale);
    }
  }

  void _star(Canvas canvas, Offset at, double radius) => canvas.drawPath(
    Path()..addPolygon([
      for (var i = 0; i < 10; i++)
        at +
            Offset.fromDirection(
              -math.pi / 2 + i * math.pi / 5,
              i.isEven ? radius : radius * 0.45,
            ),
    ], true),
    Paint()..color = ink,
  );

  void _arc(
    Canvas canvas,
    Offset center,
    double radius,
    String text,
    double scale, {
    required bool isTop,
  }) {
    List<TextPainter> lettersAt(double factor) => [
      for (final character in text.characters)
        TextPainter(
          text: TextSpan(
            text: character,
            style: style.copyWith(
              fontSize: (style.fontSize ?? 12) * scale * factor,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout(),
    ];
    double lengthOf(List<TextPainter> letters, double gap) =>
        letters.fold<double>(-gap, (sum, letter) => sum + letter.width + gap);

    var letters = lettersAt(1);
    var gap = _spacing * scale;
    final fit = fitOf(lengthOf(letters, gap), radius);
    if (fit < 1) {
      for (final letter in letters) {
        letter.dispose();
      }
      letters = lettersAt(fit);
      gap *= fit;
    }
    // Clockwise along the top, the other way along the bottom.
    final way = isTop ? 1 : -1;
    var angle = -way * (math.pi / 2 + lengthOf(letters, gap) / 2 / radius);
    for (final letter in letters) {
      final at = angle + way * letter.width / 2 / radius;
      canvas
        ..save()
        ..translate(
          center.dx + math.cos(at) * radius,
          center.dy + math.sin(at) * radius,
        )
        ..rotate(at + way * math.pi / 2);
      letter.paint(canvas, Offset(-letter.width / 2, -letter.height / 2));
      canvas.restore();
      angle += way * (letter.width + gap) / radius;
      letter.dispose();
    }
  }

  @override
  bool shouldRepaint(PostmarkPainter oldDelegate) =>
      oldDelegate.top != top ||
      oldDelegate.bottom != bottom ||
      oldDelegate.style != style ||
      oldDelegate.ink != ink;
}

/// The double frame of a cancellation stamp.
class CancelPainter extends CustomPainter {
  /// Creates the painter, drawing in [ink], as an oval when [isOval].
  const new({required this.ink, required this.isOval});

  /// The colour of the frame.
  final Color ink;

  /// Whether the frame is an oval rather than a rounded rectangle.
  final bool isOval;

  @override
  void paint(Canvas canvas, Size size) {
    for (final (inset, width) in const [(1.25, 2.5), (5.0, 1.0)]) {
      final pen = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..color = ink;
      final frame = (Offset.zero & size).deflate(inset);
      if (isOval) {
        canvas.drawOval(frame, pen);
      } else {
        canvas.drawRRect(
          RRect.fromRectAndRadius(frame, Radius.circular(10 - inset)),
          pen,
        );
      }
    }
  }

  @override
  bool shouldRepaint(CancelPainter oldDelegate) =>
      oldDelegate.ink != ink || oldDelegate.isOval != isOval;
}

/// Specks of bare paper, which show only where there is ink: a rubber stamp
/// never prints quite evenly. The specks are the same every time.
class DryInkPainter extends CustomPainter {
  /// Creates the painter, with specks of [paper].
  const new({required this.paper});

  /// The colour of the paper.
  final Color paper;

  static const int _specks = 1500;

  @override
  void paint(Canvas canvas, Size size) {
    final speck = Paint()..color = paper.withValues(alpha: 0.85);
    // Steps by irrational numbers spread points evenly without a pattern.
    double part(int i, double step) => (i * step) % 1;
    for (var i = 1; i <= _specks; i++) {
      canvas.drawCircle(
        Offset(
          part(i, 0.7548776662) * size.width,
          part(i, 0.5698402910) * size.height,
        ),
        0.2 + part(i, 0.6180339887) * 0.38,
        speck,
      );
    }
  }

  @override
  bool shouldRepaint(DryInkPainter oldDelegate) => oldDelegate.paper != paper;
}
