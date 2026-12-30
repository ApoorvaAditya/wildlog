import 'dart:math' as math;

import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/l10n/park_presentation.dart';
import 'package:wildlog/features/parks/presentation/map/country_map.dart';
import 'package:wildlog/features/parks/presentation/map/park_map_layout.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/features/parks/presentation/widgets/status_mark.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// A country's flat map: regions shaded by the furthest status of their
/// parks, a pin per park, and the parks outside the map as chips below it.
/// Tapping a pin or a chip calls [onParkSelected].
///
/// Screen readers get one summary label: the list view is the accessible way
/// to open a park.
class ParkMap extends StatelessWidget {
  /// Creates the map of [layout].
  const new({required this.layout, required this.onParkSelected, super.key});

  /// What to draw.
  final ParkMapLayout layout;

  /// Called with the park the user tapped.
  final ValueChanged<Park> onParkSelected;

  /// How far from a pin, in logical pixels on screen, a tap still hits it.
  static const double tapRadius = 16;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          container: true,
          label: l10n.parkMapSemanticLabel,
          excludeSemantics: true,
          child: AspectRatio(
            aspectRatio: layout.map.size.aspectRatio,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final scale = constraints.maxWidth / layout.map.size.width;
                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTapUp: (details) {
                    final hit = layout.parkAt(
                      details.localPosition / scale,
                      radius: tapRadius / scale,
                    );
                    if (hit case Some(value: final park)) onParkSelected(park);
                  },
                  // Like d3, the far Aleutians fall just left of the map.
                  child: ClipRect(
                    child: CustomPaint(
                      size: Size(constraints.maxWidth, constraints.maxHeight),
                      painter: ContourPainter(
                        color: context.colorScheme.onSurface,
                      ),
                      foregroundPainter: ParkMapPainter(
                        layout: layout,
                        colors: context.colorScheme,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        if (layout.offMap.isNotEmpty) ...[
          SizedBox(height: context.spacing.sm),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    l10n.parkMapOffMap,
                    style: context.textTheme.titleSmall,
                  ),
                ),
                SizedBox(height: context.spacing.xs),
                Wrap(
                  spacing: context.spacing.sm,
                  runSpacing: context.spacing.xs,
                  children: [
                    for (final (:park, :status) in layout.offMap)
                      ActionChip(
                        avatar: StatusMark(status: status),
                        label: ParkNameText(park),
                        onPressed: () => onParkSelected(park),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// Paints the states and pins of a [ParkMapLayout], scaled to the canvas.
class ParkMapPainter extends CustomPainter {
  /// Creates the painter.
  new({required this.layout, required this.colors});

  /// What to draw.
  final ParkMapLayout layout;

  /// The theme's colours.
  final ColorScheme colors;

  /// Outlines turned into paths once per map.
  static final Expando<Map<String, Path>> _paths = Expando();

  static Map<String, Path> _pathsOf(CountryMap map) => _paths[map] ??= {
    for (final MapEntry(:key, :value) in map.outlines.entries)
      key: _pathOf(value),
  };

  static Path _pathOf(List<List<double>> rings) {
    final path = Path()..fillType = PathFillType.evenOdd;
    for (final ring in rings) {
      for (var i = 0; i + 1 < ring.length; i += 2) {
        if (i == 0) {
          path.moveTo(ring[i], ring[i + 1]);
        } else {
          path.lineTo(ring[i], ring[i + 1]);
        }
      }
      path.close();
    }
    return path;
  }

  /// Lower is drawn later, on top: completed parks sit above the rest.
  static int _drawOrder(ParkStatus status) => switch (status) {
    ParkStatus.notVisited => 0,
    ParkStatus.needToGoBack => 1,
    ParkStatus.mostlyComplete => 2,
    ParkStatus.completed => 3,
  };

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / layout.map.size.width;
    canvas
      ..save()
      ..scale(scale);
    final land = colors.surfaceContainerLow;
    final border = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8 / scale.clamp(0.5, 2)
      ..color = colors.outlineVariant;
    for (final MapEntry(:key, :value) in _pathsOf(layout.map).entries) {
      // A faint tint of the furthest status; the marks carry the detail.
      final fill = Paint()
        ..color = switch (layout.shades[key]) {
          final status? when status.isVisited => Color.alphaBlend(
            status.color(colors).withValues(alpha: 0.18),
            land,
          ),
          _ => land,
        };
      canvas
        ..drawPath(value, fill)
        ..drawPath(value, border);
    }
    final radius = 6 / scale.clamp(0.5, 2);
    final placed = [...layout.placed]
      ..sort((a, b) => _drawOrder(a.status) - _drawOrder(b.status));
    for (final park in placed) {
      StatusMarkPainter(
        status: park.status,
        color: park.status.color(colors),
      ).paintAt(canvas, park.position, radius);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(ParkMapPainter oldDelegate) =>
      oldDelegate.layout != layout || oldDelegate.colors != colors;
}

/// Faint contour lines behind the map, like a topographic sheet. Drawn from
/// a fixed seed, so they never move. Decorative only.
class ContourPainter extends CustomPainter {
  /// Creates the painter, drawing in [color] at 7% opacity.
  const new({required this.color});

  /// The ink, before opacity.
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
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
