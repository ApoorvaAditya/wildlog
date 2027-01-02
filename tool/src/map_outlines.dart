// What the map generators share: outlines read from GeoJSON, drawn with the
// app's own projections, and written as Dart source.
import 'package:wildlog/features/parks/presentation/map/conic_projection.dart';

/// The rings of each region, each a flat `x0, y0, x1, y1, ...` list.
typedef Outlines = Map<String, List<List<double>>>;

/// Decodes a GeoJSON feature [collection] of regions, in degrees, into rings
/// keyed by ISO 3166-2 code. [regionOf] reads the code from a feature's
/// properties, and [projectionOf] gives what the region is drawn with; a
/// feature without either is left out. Points are to the nearest of [steps]
/// to the unit.
Outlines decodeFeatures(
  Map<String, Object?> collection, {
  required String? Function(Map<String, Object?> properties) regionOf,
  required ConicProjection? Function(String region) projectionOf,
  required int steps,
}) {
  final features = collection['features'];
  final out = <String, List<List<double>>>{};
  for (final feature
      in (features is List<Object?> ? features : const <Object?>[])
          .whereType<Map<String, Object?>>()) {
    final properties = feature['properties'];
    final geometry = feature['geometry'];
    if (properties is! Map<String, Object?> ||
        geometry is! Map<String, Object?>) {
      continue;
    }
    final region = regionOf(properties);
    if (region == null) continue;
    final projection = projectionOf(region);
    if (projection == null) continue;

    List<double> ring(List<Object?> points) => [
      for (final point in points.map(pairOf))
        ...() {
          final (x, y) = projection.place(
            longitude: point.$1,
            latitude: point.$2,
          );
          return [roundTo(x, steps), roundTo(y, steps)];
        }(),
    ];

    out[region] = [
      for (final polygon in polygonsOf(
        geometry['type'],
        geometry['coordinates'],
      ))
        for (final r in polygon.whereType<List<Object?>>()) ring(r),
    ];
  }
  return out;
}

/// The polygons of a `Polygon` or `MultiPolygon`'s [parts].
List<List<Object?>> polygonsOf(Object? type, Object? parts) =>
    switch ((type, parts)) {
      ('Polygon', final List<Object?> rings) => [rings],
      ('MultiPolygon', final List<Object?> polygons) =>
        polygons.whereType<List<Object?>>().toList(),
      _ => const [],
    };

/// Writes [outlines] to [out] as the constant [name].
void renderMap(StringBuffer out, String name, Outlines outlines) {
  out.writeln('const Map<String, List<List<double>>> $name = {');
  for (final region in outlines.keys.toList()..sort()) {
    out.writeln("  '$region': [");
    for (final ring in outlines[region] ?? const <List<double>>[]) {
      out.writeln('    [${ring.map(_format).join(',')}],');
    }
    out.writeln('  ],');
  }
  out.writeln('};');
}

/// The two numbers of a JSON pair.
(double, double) pairOf(Object? value) => switch (value) {
  [final num a, final num b] => (a.toDouble(), b.toDouble()),
  _ => (1, 0),
};

/// [value] to the nearest of [steps] to the unit.
double roundTo(double value, int steps) =>
    (value * steps).roundToDouble() / steps;

String _format(double value) =>
    value == value.roundToDouble() ? value.toInt().toString() : '$value';
