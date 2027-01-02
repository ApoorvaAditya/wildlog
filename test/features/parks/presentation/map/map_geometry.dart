import 'dart:ui';

import 'package:wildlog/features/parks/presentation/map/map_area.dart';
import 'package:wildlog/features/parks/presentation/map/park_map_layout.dart';

/// How far [point] is from the nearest edge of [region]'s outline.
double distanceToEdge(MapArea area, String region, Offset point) {
  var best = double.infinity;
  for (final ring in area.outlines[region] ?? const <List<double>>[]) {
    for (var i = 0; i + 3 < ring.length; i += 2) {
      final a = Offset(ring[i], ring[i + 1]);
      final ab = Offset(ring[i + 2], ring[i + 3]) - a;
      final length2 = ab.distanceSquared;
      final t = length2 == 0
          ? 0.0
          : (((point - a).dx * ab.dx + (point - a).dy * ab.dy) / length2).clamp(
              0.0,
              1.0,
            );
      final distance = (point - (a + ab * t)).distance;
      if (distance < best) best = distance;
    }
  }
  return best;
}

/// Even-odd point in polygon over every ring of [region]'s outline.
bool isInside(MapArea area, String region, Offset point) {
  var inside = false;
  for (final ring in area.outlines[region] ?? const <List<double>>[]) {
    for (var i = 0, j = ring.length - 2; i < ring.length; j = i, i += 2) {
      final (xi, yi, xj, yj) = (ring[i], ring[i + 1], ring[j], ring[j + 1]);
      if ((yi > point.dy) != (yj > point.dy) &&
          point.dx < (xj - xi) * (point.dy - yi) / (yj - yi) + xi) {
        inside = !inside;
      }
    }
  }
  return inside;
}

/// The parks of [shown] whose pin is neither in nor within [slack] units of one
/// of their regions. Parks that are mostly water may sit just off the
/// simplified coast.
List<String> misplacedIn(MapAreaLayout shown, {required double slack}) {
  final area = shown.area;
  return [
    for (final (:park, status: _, :position) in shown.placed)
      if (area.window.topLeft +
              position.scale(area.window.width, area.window.height)
          case final point
          when !park.regions.items.any(
            (r) =>
                isInside(area, r.value, point) ||
                distanceToEdge(area, r.value, point) < slack,
          ))
        '${park.id.value} at $point',
  ];
}
