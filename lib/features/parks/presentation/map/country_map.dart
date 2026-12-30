import 'dart:ui' show Offset, Size;

import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';
import 'package:wildlog/features/parks/domain/value_objects/geo_point.dart';
import 'package:wildlog/features/parks/presentation/map/albers_usa_projection.dart';
import 'package:wildlog/features/parks/presentation/map/us_state_outlines.g.dart';

/// A flat map of one country: its region outlines, already projected into a
/// viewport of [size], and how to place a park on it.
///
/// Flat maps are code, because each country needs its own projection; the
/// parks are data. A country without one is still shown in lists.
abstract interface class CountryMap {
  /// The flat map of [country], or `None` when there is none yet.
  static Option<CountryMap> of(Country country) => switch (country.code) {
    'US' => const Some(UsMap()),
    _ => const None(),
  };

  /// The viewport the outlines are drawn in.
  Size get size;

  /// Each region's rings as flat `x0, y0, x1, y1, ...` lists, keyed by ISO
  /// 3166-2 code.
  Map<String, List<List<double>>> get outlines;

  /// Where [point] lies in the viewport, or `None` when it is off the map.
  Option<Offset> project(GeoPoint point);
}

/// The US with Alaska and Hawaii in insets (d3's Albers USA).
final class UsMap implements CountryMap {
  /// Creates the map.
  const new();

  @override
  Size get size => const Size(usMapWidth, usMapHeight);

  @override
  Map<String, List<List<double>>> get outlines => usStateOutlines;

  @override
  Option<Offset> project(GeoPoint point) => AlbersUsaProjection.project(point);
}
