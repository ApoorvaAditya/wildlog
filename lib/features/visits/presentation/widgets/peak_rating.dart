import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_rating.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// A rating of one to five peaks. Tapping the chosen peak again clears it,
/// because a visit need not have a rating. The chosen peaks are filled with
/// the theme's `primaryContainer` (blaze on the permit) and edged in
/// `primary`; the others are only outlined, so colour is not the only sign.
class PeakRating extends StatelessWidget {
  /// Creates the rating.
  const new({required this.rating, required this.onChanged, super.key});

  /// The chosen rating, if any.
  final Option<VisitRating> rating;

  /// Called with the new rating, or `None` when it is cleared.
  final ValueChanged<Option<VisitRating>> onChanged;

  @override
  Widget build(BuildContext context) {
    final chosen = rating.map((r) => r.value).getOrElse(() => 0);
    final scheme = context.colorScheme;
    // Tapping the chosen peak again clears it.
    void pick(int value) => onChanged(
      value == chosen ? const None() : VisitRating.create(value).toOption(),
    );
    return Row(
      children: [
        for (final value in [
          for (var i = VisitRating.min; i <= VisitRating.max; i++) i,
        ])
          // Each has an equal share of the width.
          Expanded(
            child: Semantics(
              button: true,
              onTap: () => pick(value),
              selected: value == chosen,
              label: context.l10n.visitRatingOption(value),
              excludeSemantics: true,
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () => pick(value),
                child: SizedBox(
                  height: kMinInteractiveDimension,
                  child: Center(
                    child: CustomPaint(
                      size: const Size(36, 28),
                      painter: PeakPainter(
                        color: value <= chosen
                            ? scheme.primaryContainer
                            : scheme.outline,
                        filled: value <= chosen,
                        edge: value <= chosen
                            ? Some(scheme.primary)
                            : const None(),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// One mountain peak with a snow line, filled or outlined.
class PeakPainter extends CustomPainter {
  /// Creates the painter.
  const new({
    required this.color,
    required this.filled,
    this.edge = const None(),
  });

  /// The peak's colour.
  final Color color;

  /// A thin line round a filled peak, where its colour is pale against the
  /// ground.
  final Option<Color> edge;

  /// Whether the peak is solid; otherwise it is an outline.
  final bool filled;

  @override
  void paint(Canvas canvas, Size size) {
    final peak = Path()
      ..moveTo(0, size.height)
      ..lineTo(size.width * 0.5, 0)
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(
      peak,
      Paint()
        ..color = color
        ..style = filled ? PaintingStyle.fill : PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeJoin = StrokeJoin.round,
    );
    edge.match(
      () {},
      (color) => canvas.drawPath(
        peak,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..strokeJoin = StrokeJoin.round,
      ),
    );
  }

  @override
  bool shouldRepaint(PeakPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.filled != filled ||
      oldDelegate.edge != edge;
}
