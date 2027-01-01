// Generates `lib/features/parks/presentation/map/us_state_outlines.g.dart`:
// the outlines of the US as `const` lists of points, already projected.
//
// Both sources are the Census Bureau's cartographic boundaries, which are in
// the public domain.
//
// - The 48 states and DC come from the us-atlas package (ISC license, 2017
//   boundaries at 1:10m). `states-albers-10m.json` is drawn with d3's
//   `geoAlbersUsa` (scale 1300, translate [487.5, 305]) in 975 x 610:
//     npm pack us-atlas@3.0.1 && tar xzf us-atlas-3.0.1.tgz
// - The insets (Alaska, Hawaii, American Samoa and the Virgin Islands) are
//   seen much closer, so they come from the 1:500k file of 2025, in degrees,
//   and are projected here with the app's own `UsProjections`:
//     url=https://www2.census.gov/geo/tiger/GENZ2025/shp
//     curl -fO "$url/cb_2025_us_state_500k.zip"
//     unzip cb_2025_us_state_500k.zip
//     shp() { npx -y mapshaper@0.8.41 -i cb_2025_us_state_500k.shp \
//       -filter "STATEFP=='$1'" "${@:3}" \
//       -o format=geojson precision=0.0001 "$2"; }
//     shp 02 ak.json -clip bbox=-180,50,-129,72 \
//       -filter-islands min-area=60km2 -simplify interval=1500
//     shp 15 hi.json -clip bbox=-161,18.5,-154,22.5 -simplify interval=250
//     shp 60 as.json -clip bbox=-170.9,-14.4,-170.5,-14.2
//     shp 78 vi.json
//   Alaska loses the Aleutians past 180 degrees and islands too small to see,
//   and Alaska and Hawaii are simplified. American Samoa keeps only Tutuila
//   and Aunu'u: Manu'a, 100 km east, and the atolls would shrink Tutuila to a
//   speck. The Virgin Islands are whole.
//
//   fvm dart run tool/generate_us_map.dart \
//     package/states-albers-10m.json ak.json hi.json as.json vi.json
//   fvm dart format lib/features/parks/presentation/map/us_state_outlines.g.dart
//
// Compiling the outlines in means the map cannot fail to load. Park pins are
// projected at runtime by `UsProjections`, and a test checks that each park
// lands inside its state.
import 'dart:convert';
import 'dart:io';

import 'package:wildlog/features/parks/presentation/map/conic_projection.dart';
import 'package:wildlog/features/parks/presentation/map/us_projections.dart';

const String _output =
    'lib/features/parks/presentation/map/us_state_outlines.g.dart';

/// Census FIPS code to the ISO 3166-2 code of that state.
const Map<String, String> _regionOfFips = {
  '01': 'US-AL',
  '02': 'US-AK',
  '04': 'US-AZ',
  '05': 'US-AR',
  '06': 'US-CA',
  '08': 'US-CO',
  '09': 'US-CT',
  '10': 'US-DE',
  '11': 'US-DC',
  '12': 'US-FL',
  '13': 'US-GA',
  '15': 'US-HI',
  '16': 'US-ID',
  '17': 'US-IL',
  '18': 'US-IN',
  '19': 'US-IA',
  '20': 'US-KS',
  '21': 'US-KY',
  '22': 'US-LA',
  '23': 'US-ME',
  '24': 'US-MD',
  '25': 'US-MA',
  '26': 'US-MI',
  '27': 'US-MN',
  '28': 'US-MS',
  '29': 'US-MO',
  '30': 'US-MT',
  '31': 'US-NE',
  '32': 'US-NV',
  '33': 'US-NH',
  '34': 'US-NJ',
  '35': 'US-NM',
  '36': 'US-NY',
  '37': 'US-NC',
  '38': 'US-ND',
  '39': 'US-OH',
  '40': 'US-OK',
  '41': 'US-OR',
  '42': 'US-PA',
  '44': 'US-RI',
  '45': 'US-SC',
  '46': 'US-SD',
  '47': 'US-TN',
  '48': 'US-TX',
  '49': 'US-UT',
  '50': 'US-VT',
  '51': 'US-VA',
  '53': 'US-WA',
  '54': 'US-WV',
  '55': 'US-WI',
  '56': 'US-WY',
  '60': 'US-AS',
  '78': 'US-VI',
};

/// The rings of each region, each a flat `x0, y0, x1, y1, ...` list.
typedef Outlines = Map<String, List<List<double>>>;

/// The regions that are maps of their own, and the name of their constant.
const Map<String, String> _insets = {
  'US-AK': 'usAlaskaOutlines',
  'US-HI': 'usHawaiiOutlines',
  'US-AS': 'usAmericanSamoaOutlines',
  'US-VI': 'usVirginIslandsOutlines',
};

void main(List<String> args) {
  if (args.length < 2) {
    stderr.writeln(
      'usage: fvm dart run tool/generate_us_map.dart '
      '<states-albers-10m.json> <inset.geojson>...',
    );
    exitCode = 64;
    return;
  }
  final [albers, ...insets] = [
    for (final path in args) jsonDecode(File(path).readAsStringSync()),
  ];
  if (albers is! Map<String, Object?>) {
    stderr.writeln('generate_us_map: not a TopoJSON object');
    exitCode = 65;
    return;
  }
  final outlines = {
    ...decodeStates(albers)
      ..removeWhere((region, _) => _insets.containsKey(region)),
    for (final inset in insets.whereType<Map<String, Object?>>())
      ...decodeFeatures(inset, {
        'US-AK': UsProjections.alaska,
        'US-HI': UsProjections.hawaii,
        'US-AS': UsProjections.americanSamoa,
        'US-VI': UsProjections.virginIslands,
      }),
  };
  final missing = _regionOfFips.values.where(
    (region) => outlines[region]?.isEmpty ?? true,
  );
  if (missing.isNotEmpty) {
    stderr.writeln('generate_us_map: no outline for ${missing.join(', ')}');
    exitCode = 65;
    return;
  }
  File(_output).writeAsStringSync(render(outlines));
  stdout.writeln('wrote $_output (${outlines.length} regions)');
}

/// Decodes the `states` object of a quantized [topology], already projected,
/// into rings of `x, y` pairs, keyed by ISO 3166-2 code.
Outlines decodeStates(Map<String, Object?> topology) {
  final transform = topology['transform'];
  final arcsJson = topology['arcs'];
  final objects = topology['objects'];
  if (transform is! Map<String, Object?> ||
      arcsJson is! List<Object?> ||
      objects is! Map<String, Object?>) {
    return {};
  }
  final scale = _pair(transform['scale']);
  final translate = _pair(transform['translate']);

  // Absolute coordinates of every arc (TopoJSON stores deltas).
  final arcs = [
    for (final arc in arcsJson.whereType<List<Object?>>())
      () {
        var x = 0;
        var y = 0;
        return [
          for (final point in arc.whereType<List<Object?>>())
            () {
              x += _int(point[0]);
              y += _int(point[1]);
              return (x * scale.$1 + translate.$1, y * scale.$2 + translate.$2);
            }(),
        ];
      }(),
  ];

  List<double> ring(List<Object?> indexes) {
    final points = <(double, double)>[];
    for (final index in indexes.map(_int)) {
      final arc = index >= 0 ? arcs[index] : arcs[~index].reversed.toList();
      points.addAll(points.isEmpty ? arc : arc.skip(1));
    }
    return [
      for (final (x, y) in points) ...[_round(x, 10), _round(y, 10)],
    ];
  }

  final states = objects['states'];
  final geometries = states is Map<String, Object?>
      ? states['geometries']
      : null;
  final out = <String, List<List<double>>>{};
  for (final geometry
      in (geometries is List<Object?> ? geometries : const <Object?>[])
          .whereType<Map<String, Object?>>()) {
    final region = _regionOfFips[geometry['id']];
    if (region == null) continue;
    out[region] = [
      for (final polygon in _polygons(geometry['type'], geometry['arcs']))
        for (final r in polygon.whereType<List<Object?>>()) ring(r),
    ];
  }
  return out;
}

/// Decodes a GeoJSON feature [collection] of states, in degrees, into rings
/// drawn with the [projections] of their regions, keyed by ISO 3166-2 code.
Outlines decodeFeatures(
  Map<String, Object?> collection,
  Map<String, ConicProjection> projections,
) {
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
    final region = _regionOfFips[properties['STATEFP']];
    final projection = projections[region];
    if (region == null || projection == null) continue;

    List<double> ring(List<Object?> points) => [
      for (final point in points.map(_pair))
        ...() {
          final (x, y) = projection.place(
            longitude: point.$1,
            latitude: point.$2,
          );
          // Finer than the states': the insets are seen much closer.
          return [_round(x, 100), _round(y, 100)];
        }(),
    ];

    out[region] = [
      for (final polygon in _polygons(
        geometry['type'],
        geometry['coordinates'],
      ))
        for (final r in polygon.whereType<List<Object?>>()) ring(r),
    ];
  }
  return out;
}

/// The polygons of a `Polygon` or `MultiPolygon`'s [parts].
List<List<Object?>> _polygons(Object? type, Object? parts) =>
    switch ((type, parts)) {
      ('Polygon', final List<Object?> rings) => [rings],
      ('MultiPolygon', final List<Object?> polygons) =>
        polygons.whereType<List<Object?>>().toList(),
      _ => const [],
    };

/// The Dart source of the generated file.
String render(Outlines outlines) {
  final out = StringBuffer()
    ..writeln('// GENERATED by tool/generate_us_map.dart: do not edit.')
    ..writeln(
      "// Source: the Census Bureau's cartographic boundaries (public domain):",
    )
    ..writeln(
      '// the states from us-atlas 3.0.1 states-albers-10m.json (ISC license,',
    )
    ..writeln('// 2017, 1:10m), the insets from cb_2025_us_state_500k.')
    ..writeln('// coverage:ignore-file')
    ..writeln('// ignore_for_file: type=lint')
    ..writeln()
    ..writeln(
      "/// Each state's rings as flat `x0, y0, x1, y1, ...` lists, drawn",
    )
    ..writeln('/// with `UsProjections.lower48`. Keyed by ISO 3166-2 code.');
  _renderMap(out, 'usStateOutlines', {
    for (final MapEntry(:key, :value) in outlines.entries)
      if (!_insets.containsKey(key)) key: value,
  });
  for (final MapEntry(key: region, value: name) in _insets.entries) {
    out
      ..writeln()
      ..writeln("/// The rings of $region, like the states'.");
    _renderMap(out, name, {region: outlines[region] ?? const []});
  }
  return out.toString();
}

void _renderMap(StringBuffer out, String name, Outlines outlines) {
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

(double, double) _pair(Object? value) => switch (value) {
  [final num a, final num b] => (a.toDouble(), b.toDouble()),
  _ => (1, 0),
};

int _int(Object? value) => value is num ? value.toInt() : 0;

double _round(double value, int steps) =>
    (value * steps).roundToDouble() / steps;

String _format(double value) =>
    value == value.roundToDouble() ? value.toInt().toString() : '$value';
