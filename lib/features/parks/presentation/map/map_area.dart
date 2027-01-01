import 'dart:ui' show Offset, Rect, Size;

import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/domain/value_objects/geo_point.dart';
import 'package:wildlog/features/parks/presentation/map/conic_projection.dart';
import 'package:wildlog/l10n/l10n.dart';

/// A part of a country that is drawn as one map: its region outlines,
/// already projected, and how to place a park on it.
final class MapArea {
  /// The area that [window] cuts out of what [projection] draws.
  const new({
    required this.window,
    required this.outlines,
    required this.projection,
  });

  /// The part of the drawing that shows.
  final Rect window;

  /// Each region's rings as flat `x0, y0, x1, y1, ...` lists, in the
  /// coordinates of [window], keyed by ISO 3166-2 code.
  final Map<String, List<List<double>>> outlines;

  /// What the outlines were drawn with.
  final ConicProjection projection;

  /// The shape of the map.
  Size get size => window.size;

  /// Where [point] lies, as fractions of the map's width and height, or
  /// `None` when it is off the map.
  Option<Offset> project(GeoPoint point) {
    final (x, y) = projection.place(
      latitude: point.latitude,
      longitude: point.longitude,
    );
    return window.contains(Offset(x, y))
        ? Some(
            Offset(
              (x - window.left) / window.width,
              (y - window.top) / window.height,
            ),
          )
        : const None();
  }
}

/// An area too far away for the main map, shown as a small map of its own.
final class MapInset {
  /// Shows [area] under the name that [name] gives it.
  const new({required this.name, required this.area});

  /// The area's name in the user's language.
  final String Function(AppLocalizations l10n) name;

  /// Its map.
  final MapArea area;
}
