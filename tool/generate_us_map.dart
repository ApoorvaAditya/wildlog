// Generates `lib/features/parks/presentation/map/us_state_outlines.g.dart`:
// the outline of every US state (and DC) as `const` lists of points, already
// projected with d3's `geoAlbersUsa` (scale 1300, translate [487.5, 305]) to
// fit a 975 x 610 viewport, with Alaska and Hawaii in insets.
//
// The source is `states-albers-10m.json` from the us-atlas package (ISC
// license, derived from the Census Bureau's 2017 cartographic boundaries):
//   npm pack us-atlas@3.0.1 && tar xzf us-atlas-3.0.1.tgz
//   fvm dart run tool/generate_us_map.dart package/states-albers-10m.json
//
// Compiling the outlines in means the map cannot fail to load. Park pins are
// projected at runtime by `AlbersUsaProjection`, which uses the same
// parameters, and a test checks that each park lands inside its state.
import 'dart:convert';
import 'dart:io';

const String _output =
    'lib/features/parks/presentation/map/us_state_outlines.g.dart';

/// Census FIPS code to the `UsRegion` value of that state.
const Map<String, String> _regionOfFips = {
  '01': 'alabama',
  '02': 'alaska',
  '04': 'arizona',
  '05': 'arkansas',
  '06': 'california',
  '08': 'colorado',
  '09': 'connecticut',
  '10': 'delaware',
  '11': 'districtOfColumbia',
  '12': 'florida',
  '13': 'georgia',
  '15': 'hawaii',
  '16': 'idaho',
  '17': 'illinois',
  '18': 'indiana',
  '19': 'iowa',
  '20': 'kansas',
  '21': 'kentucky',
  '22': 'louisiana',
  '23': 'maine',
  '24': 'maryland',
  '25': 'massachusetts',
  '26': 'michigan',
  '27': 'minnesota',
  '28': 'mississippi',
  '29': 'missouri',
  '30': 'montana',
  '31': 'nebraska',
  '32': 'nevada',
  '33': 'newHampshire',
  '34': 'newJersey',
  '35': 'newMexico',
  '36': 'newYork',
  '37': 'northCarolina',
  '38': 'northDakota',
  '39': 'ohio',
  '40': 'oklahoma',
  '41': 'oregon',
  '42': 'pennsylvania',
  '44': 'rhodeIsland',
  '45': 'southCarolina',
  '46': 'southDakota',
  '47': 'tennessee',
  '48': 'texas',
  '49': 'utah',
  '50': 'vermont',
  '51': 'virginia',
  '53': 'washington',
  '54': 'westVirginia',
  '55': 'wisconsin',
  '56': 'wyoming',
};

void main(List<String> args) {
  if (args.length != 1) {
    stderr.writeln(
      'usage: fvm dart run tool/generate_us_map.dart <states-albers-10m.json>',
    );
    exitCode = 64;
    return;
  }
  final topology = jsonDecode(File(args.single).readAsStringSync());
  if (topology is! Map<String, Object?>) {
    stderr.writeln('generate_us_map: not a TopoJSON object');
    exitCode = 65;
    return;
  }
  final outlines = decodeStates(topology);
  File(_output).writeAsStringSync(render(outlines));
  stdout.writeln('wrote $_output (${outlines.length} states)');
}

/// Decodes the `states` object of a quantized [topology] into rings of
/// `x, y` pairs, keyed by `UsRegion` value name.
Map<String, List<List<double>>> decodeStates(Map<String, Object?> topology) {
  final transform = topology['transform'];
  final arcsJson = topology['arcs'];
  final objects = topology['objects'];
  if (transform is! Map<String, Object?> ||
      arcsJson is! List<Object?> ||
      objects is! Map<String, Object?>) {
    return const {};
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
      for (final (x, y) in points) ...[_round(x), _round(y)],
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
    final arcsOf = geometry['arcs'];
    if (region == null || arcsOf is! List<Object?>) continue;
    final polygons = switch (geometry['type']) {
      'Polygon' => [arcsOf],
      'MultiPolygon' => arcsOf.whereType<List<Object?>>().toList(),
      _ => const <List<Object?>>[],
    };
    out[region] = [
      for (final polygon in polygons)
        for (final r in polygon.whereType<List<Object?>>()) ring(r),
    ];
  }
  return out;
}

/// The Dart source of the generated file.
String render(Map<String, List<List<double>>> outlines) {
  final out = StringBuffer()
    ..writeln('// GENERATED by tool/generate_us_map.dart: do not edit.')
    ..writeln('// Source: us-atlas 3.0.1 states-albers-10m.json (ISC license,')
    ..writeln(
      "// derived from the Census Bureau's 2017 cartographic boundaries).",
    )
    ..writeln('// coverage:ignore-file')
    ..writeln('// ignore_for_file: type=lint')
    ..writeln()
    ..writeln(
      "import 'package:wildlog/features/parks/domain/value_objects/us_region.dart';",
    )
    ..writeln()
    ..writeln('/// Width of the viewport the outlines are projected into.')
    ..writeln('const double usMapWidth = 975;')
    ..writeln()
    ..writeln('/// Height of the viewport the outlines are projected into.')
    ..writeln('const double usMapHeight = 610;')
    ..writeln()
    ..writeln(
      "/// Each state's rings as flat `x0, y0, x1, y1, ...` lists, in the",
    )
    ..writeln('/// 975 x 610 Albers USA viewport.')
    ..writeln('const Map<UsRegion, List<List<double>>> usStateOutlines = {');
  final regions = outlines.keys.toList()..sort();
  for (final region in regions) {
    out.writeln('  UsRegion.$region: [');
    for (final ring in outlines[region] ?? const <List<double>>[]) {
      out.writeln('    [${ring.map(_format).join(',')}],');
    }
    out.writeln('  ],');
  }
  out.writeln('};');
  return out.toString();
}

(double, double) _pair(Object? value) => switch (value) {
  [final num a, final num b] => (a.toDouble(), b.toDouble()),
  _ => (1, 0),
};

int _int(Object? value) => value is num ? value.toInt() : 0;

double _round(double value) => (value * 10).roundToDouble() / 10;

String _format(double value) =>
    value == value.roundToDouble() ? value.toInt().toString() : '$value';
