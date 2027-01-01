import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:wildlog/theme/app_theme.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The ground of every screen: the theme's surface with faint contour
/// lines over it, behind [child], and status bar icons that show on it.
class ContourBackdrop extends StatelessWidget {
  /// Draws the ground behind [child].
  const new({required this.child, super.key});

  /// The screen's content.
  final Widget child;

  @override
  Widget build(BuildContext context) => AnnotatedRegion(
    value: AppTheme.overlayStyle(context.colorScheme.brightness),
    child: ColoredBox(
      color: context.colorScheme.surface,
      child: CustomPaint(
        painter: ContourPainter(color: context.colorScheme.onSurface),
        child: child,
      ),
    ),
  );
}

/// Faint contour lines, like a topographic sheet. Drawn from
/// a fixed seed, so they never move. Decorative only.
class ContourPainter extends CustomPainter {
  /// Creates the painter, drawing in [color] at 7% opacity.
  const new({required this.color});

  /// The ink, before opacity.
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    // The outer rings are wider than the sheet. Without this they show on the
    // page beside this one while it slides in or out.
    canvas.clipRect(Offset.zero & size);
    final ink = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = color.withValues(alpha: 0.07);
    // Three hills, nine rings each, at fixed places across the sheet.
    const hills = [(0.18, 0.3, 0.0), (0.62, 0.62, 1.0), (0.9, 0.2, 2.0)];
    final unit = size.shortestSide / 12;
    for (final (hx, hy, k) in hills) {
      final center = Offset(size.width * hx, size.height * hy);
      for (var ring = 1; ring <= 9; ring++) {
        final path = Path();
        for (var step = 0; step <= 36; step++) {
          final t = step / 36 * 2 * math.pi;
          final r =
              ring *
              unit *
              (1 + 0.18 * math.sin(t * 3 + k) + 0.08 * math.cos(t * 5 + ring));
          final point = center + Offset(math.cos(t) * r, math.sin(t) * r * 0.8);
          if (step == 0) {
            path.moveTo(point.dx, point.dy);
          } else {
            path.lineTo(point.dx, point.dy);
          }
        }
        canvas.drawPath(path..close(), ink);
      }
    }
  }

  @override
  bool shouldRepaint(ContourPainter oldDelegate) => oldDelegate.color != color;
}
