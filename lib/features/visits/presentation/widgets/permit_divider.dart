import 'package:material_ui/material_ui.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The tear line of a permit: a dashed rule with a notch at each end.
/// Decorative.
class PermitDivider extends StatelessWidget {
  /// Creates the divider.
  const new({super.key});

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Padding(
      padding: EdgeInsets.symmetric(vertical: context.spacing.md),
      child: CustomPaint(
        size: const Size.fromHeight(12),
        painter: PermitDividerPainter(
          line: context.colorScheme.outlineVariant,
          notch: context.colorScheme.surface,
        ),
      ),
    ),
  );
}

/// Paints the dashes and the two notches across its width.
class PermitDividerPainter extends CustomPainter {
  /// Creates the painter.
  const new({required this.line, required this.notch});

  /// The colour of the dashes.
  final Color line;

  /// The colour of the notches: the page behind the permit.
  final Color notch;

  /// Length of a dash and of the gap after it.
  static const double dash = 6;

  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height / 2;
    final dashes = Paint()
      ..color = line
      ..strokeWidth = 1.5;
    for (var x = size.height; x < size.width - size.height; x += dash * 2) {
      canvas.drawLine(Offset(x, y), Offset(x + dash, y), dashes);
    }
    final hole = Paint()..color = notch;
    canvas
      ..drawCircle(Offset(-y, y), size.height, hole)
      ..drawCircle(Offset(size.width + y, y), size.height, hole);
  }

  @override
  bool shouldRepaint(PermitDividerPainter oldDelegate) =>
      oldDelegate.line != line || oldDelegate.notch != notch;
}
