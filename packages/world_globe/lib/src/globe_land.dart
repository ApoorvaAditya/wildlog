import 'dart:typed_data';

/// A point on the globe, in degrees.
typedef GlobePoint = ({double lat, double lng});

/// One piece of land: its border, then the holes in it.
typedef GlobePolygon = List<List<GlobePoint>>;

/// The land and the dots of a globe. Packing them takes a moment, so make this
/// once and keep it.
class GlobeLand {
  /// Packs [shapes], each made of polygons, and [dots] with a radius of
  /// [dotRadius] metres.
  factory({
    required List<List<GlobePolygon>> shapes,
    required List<GlobePoint> dots,
    required double dotRadius,
  }) {
    final polygons = shapes.expand((shape) => shape).toList();
    final rings = polygons.expand((polygon) => polygon).toList();
    return GlobeLand._(
      shapes.length + dots.length,
      Map.unmodifiable({
        'points': _packed(rings.expand((ring) => ring)),
        'rings': Int32List.fromList([for (final ring in rings) ring.length]),
        'polygons': Int32List.fromList([
          for (final polygon in polygons) polygon.length,
        ]),
        'shapes': Int32List.fromList([
          for (final shape in shapes) shape.length,
        ]),
        'dots': _packed(dots),
        'dotRadius': dotRadius,
      }),
    );
  }

  const new _(this.length, this.message);

  /// How many shapes and dots there are. Each needs a look: first the shapes,
  /// then the dots.
  final int length;

  /// What MapKit's side gets.
  final Map<String, Object> message;

  static Float64List _packed(Iterable<GlobePoint> points) =>
      Float64List.fromList([
        for (final point in points) ...[point.lat, point.lng],
      ]);
}
