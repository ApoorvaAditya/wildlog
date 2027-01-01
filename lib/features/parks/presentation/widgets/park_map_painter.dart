import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/presentation/l10n/park_presentation.dart';
import 'package:wildlog/features/parks/presentation/map/map_area.dart';
import 'package:wildlog/features/parks/presentation/map/map_camera.dart';
import 'package:wildlog/features/parks/presentation/map/park_map_layout.dart';
import 'package:wildlog/features/parks/presentation/widgets/status_mark.dart';

/// A region's outline, ready to draw, and where it is.
typedef _Shape = ({String region, Path path, Rect bounds});

/// Paints the part of a map that a [MapCamera] shows: its regions, shaded by
/// the furthest status of their parks, and a pin per park.
///
/// Pins and borders are as big on screen whatever the camera shows, so
/// zooming in pulls crowded parks apart. A moving camera only repaints: the
/// outlines are turned into paths once, and nothing is rebuilt or laid out.
class ParkMapPainter extends CustomPainter {
  /// Paints [layout] as [camera] shows it: the whole map by default.
  new({
    required this.layout,
    required this.colors,
    this.camera = const AlwaysStoppedAnimation(MapCamera.whole),
  }) : super(repaint: camera);

  /// What to draw.
  final MapAreaLayout layout;

  /// The theme's colours.
  final ColorScheme colors;

  /// The part of the map to show.
  final ValueListenable<MapCamera> camera;

  /// A pin's radius in logical pixels.
  static const double pinRadius = 5;

  /// A border's width in logical pixels.
  static const double _borderWidth = 0.6;

  static final Expando<List<_Shape>> _shapes = Expando();

  /// The outlines of [area] as paths, made once: each call gives the same
  /// ones.
  @visibleForTesting
  static List<({String region, Path path, Rect bounds})> shapesOf(
    MapArea area,
  ) => _shapes[area] ??= [
    for (final MapEntry(key: region, value: rings) in area.outlines.entries)
      () {
        final path = _pathOf(rings);
        return (region: region, path: path, bounds: path.getBounds());
      }(),
  ];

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

  @override
  void paint(Canvas canvas, Size size) {
    final camera = this.camera.value;
    final window = layout.area.window;
    final visible =
        window.topLeft + camera.origin.scale(window.width, window.height) &
        window.size * camera.span;
    final scale = size.width / visible.width;
    canvas
      ..save()
      ..clipRect(Offset.zero & size)
      ..save()
      ..scale(scale)
      ..translate(-visible.left, -visible.top);
    final land = colors.surfaceContainerLow;
    final border = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _borderWidth / scale
      ..color = colors.outlineVariant;
    for (final (:region, :path, :bounds) in shapesOf(layout.area)) {
      if (!bounds.overlaps(visible)) continue;
      // A faint tint of the furthest status; the marks carry the detail.
      final fill = Paint()
        ..color = switch (layout.shades[region]) {
          final status? when status.isVisited => Color.alphaBlend(
            status.color(colors).withValues(alpha: 0.18),
            land,
          ),
          _ => land,
        };
      canvas
        ..drawPath(path, fill)
        ..drawPath(path, border);
    }
    canvas.restore();
    for (final (park: _, :status, :position) in layout.placed) {
      StatusMarkPainter(status: status, color: status.color(colors)).paintAt(
        canvas,
        camera.toView(position).scale(size.width, size.height),
        pinRadius,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(ParkMapPainter oldDelegate) =>
      oldDelegate.layout != layout ||
      oldDelegate.colors != colors ||
      oldDelegate.camera != camera;
}
