import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';

/// A band of the permit's paper. The permit is three of them stacked: the
/// stub, the tear and the body.
enum PermitPart {
  /// Above the tear, with the top corners.
  stub,

  /// The tear line, with a notch cut into each side.
  tear,

  /// Below the tear, with the bottom corners.
  body,
}

/// Paints one [PermitPart]. The notches are cut out of the paper, so that
/// what lies behind the permit shows through them.
class PermitPaperPainter extends CustomPainter {
  /// Creates the painter.
  const new({
    required this.part,
    required this.paper,
    required this.edge,
    required this.perforation,
  });

  /// Which band this is.
  final PermitPart part;

  /// The colour of the paper.
  final Color paper;

  /// The outline round the permit, for a ground that is nearly the colour of
  /// the paper.
  final Option<Color> edge;

  /// The colour of the dashes of the tear.
  final Color perforation;

  /// The radius of the permit's corners.
  static const double corner = 16;

  /// The radius of the notches.
  static const double notch = 9;

  /// Length of a dash and of the gap after it.
  static const double dash = 6;

  /// How far the tear is painted over its neighbours, so that no hairline
  /// shows between them.
  static const double _seam = 0.5;

  @override
  void paint(Canvas canvas, Size size) {
    final Size(:width, :height) = size;
    const radius = Radius.circular(corner);
    const bite = Radius.circular(notch);
    final middle = height / 2;
    final fill = Paint()..color = paper;
    switch (part) {
      case PermitPart.stub:
        canvas.drawRRect(
          RRect.fromRectAndCorners(
            Offset.zero & size,
            topLeft: radius,
            topRight: radius,
          ),
          fill,
        );
      case PermitPart.body:
        canvas.drawRRect(
          RRect.fromRectAndCorners(
            Offset.zero & size,
            bottomLeft: radius,
            bottomRight: radius,
          ),
          fill,
        );
      case PermitPart.tear:
        canvas.drawPath(
          Path()
            ..moveTo(0, -_seam)
            ..lineTo(width, -_seam)
            ..lineTo(width, middle - notch)
            ..arcToPoint(
              Offset(width, middle + notch),
              radius: bite,
              clockwise: false,
            )
            ..lineTo(width, height + _seam)
            ..lineTo(0, height + _seam)
            ..lineTo(0, middle + notch)
            ..arcToPoint(
              Offset(0, middle - notch),
              radius: bite,
              clockwise: false,
            )
            ..close(),
          fill,
        );
        final dashes = Paint()
          ..color = perforation
          ..strokeWidth = 2;
        final end = width - notch - dash;
        for (var x = notch + dash; x < end; x += dash * 2) {
          final to = x + dash < end ? x + dash : end;
          canvas.drawLine(Offset(x, middle), Offset(to, middle), dashes);
        }
    }
    edge.match(() {}, (color) => _outline(canvas, size, color));
  }

  /// Strokes the permit's outside, leaving the joins between the bands.
  void _outline(Canvas canvas, Size size, Color color) {
    final Size(:width, :height) = size;
    const radius = Radius.circular(corner);
    const bite = Radius.circular(notch);
    const left = 0.5;
    final right = width - 0.5;
    final middle = height / 2;
    final path = switch (part) {
      PermitPart.stub =>
        Path()
          ..moveTo(left, height)
          ..lineTo(left, corner)
          ..arcToPoint(const Offset(corner, 0.5), radius: radius)
          ..lineTo(width - corner, 0.5)
          ..arcToPoint(Offset(right, corner), radius: radius)
          ..lineTo(right, height),
      PermitPart.tear =>
        Path()
          // From where the fill starts, or it would nick the stub's line.
          ..moveTo(right, -_seam)
          ..lineTo(right, middle - notch)
          ..arcToPoint(
            Offset(right, middle + notch),
            radius: bite,
            clockwise: false,
          )
          ..lineTo(right, height)
          ..moveTo(left, height)
          ..lineTo(left, middle + notch)
          ..arcToPoint(
            Offset(left, middle - notch),
            radius: bite,
            clockwise: false,
          )
          ..lineTo(left, -_seam),
      PermitPart.body =>
        Path()
          ..moveTo(right, 0)
          ..lineTo(right, height - corner)
          ..arcToPoint(Offset(width - corner, height - 0.5), radius: radius)
          ..lineTo(corner, height - 0.5)
          ..arcToPoint(Offset(left, height - corner), radius: radius)
          ..lineTo(left, 0),
    };
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
  }

  @override
  bool shouldRepaint(PermitPaperPainter oldDelegate) =>
      oldDelegate.part != part ||
      oldDelegate.paper != paper ||
      oldDelegate.edge != edge ||
      oldDelegate.perforation != perforation;
}
