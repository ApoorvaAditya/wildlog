import 'dart:math' as math;
import 'dart:ui' show Offset, Rect;

import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/domain/value_objects/geo_point.dart';

/// d3's `geoAlbersUsa` with scale 1300 and translate (487.5, 305): the
/// projection the generated state outlines were drawn with, so a park's pin
/// lands where its state is.
///
/// The lower 48 states use an Albers equal-area conic; Alaska and Hawaii are
/// drawn in insets at the bottom left. A point outside all three areas (the
/// other territories, for example) has no position: `None`.
abstract final class AlbersUsaProjection {
  static const double _k = 1300;
  static const double _x = 487.5;
  static const double _y = 305;
  static const double _epsilon = 1e-6;

  static final _Conic _lower48 = _Conic(
    rotate: 96,
    centerLongitude: -0.6,
    centerLatitude: 38.7,
    parallels: (29.5, 45.5),
    scale: _k,
    translate: const Offset(_x, _y),
    extent: const Rect.fromLTRB(
      _x - 0.455 * _k,
      _y - 0.238 * _k,
      _x + 0.455 * _k,
      _y + 0.238 * _k,
    ),
  );

  static final _Conic _alaska = _Conic(
    rotate: 154,
    centerLongitude: -2,
    centerLatitude: 58.5,
    parallels: (55, 65),
    scale: 0.35 * _k,
    translate: const Offset(_x - 0.307 * _k, _y + 0.201 * _k),
    extent: const Rect.fromLTRB(
      _x - 0.425 * _k + _epsilon,
      _y + 0.120 * _k + _epsilon,
      _x - 0.214 * _k - _epsilon,
      _y + 0.234 * _k - _epsilon,
    ),
  );

  static final _Conic _hawaii = _Conic(
    rotate: 157,
    centerLongitude: -3,
    centerLatitude: 19.9,
    parallels: (8, 18),
    scale: _k,
    translate: const Offset(_x - 0.205 * _k, _y + 0.212 * _k),
    extent: const Rect.fromLTRB(
      _x - 0.214 * _k + _epsilon,
      _y + 0.166 * _k + _epsilon,
      _x - 0.115 * _k - _epsilon,
      _y + 0.234 * _k - _epsilon,
    ),
  );

  /// Where [point] is drawn in the 975 x 610 map, or `None` when it is in
  /// none of the lower 48, the Alaska inset or the Hawaii inset.
  static Option<Offset> project(GeoPoint point) => _lower48
      .project(point)
      .alt(() => _alaska.project(point))
      .alt(() => _hawaii.project(point));
}

/// One conic equal-area projection, clipped to its extent (d3's
/// `geoConicEqualArea` with `rotate([rotate, 0])`).
final class _Conic {
  factory({
    required double rotate,
    required double centerLongitude,
    required double centerLatitude,
    required (double, double) parallels,
    required double scale,
    required Offset translate,
    required Rect extent,
  }) {
    final sinY0 = math.sin(_radians(parallels.$1));
    final n = (sinY0 + math.sin(_radians(parallels.$2))) / 2;
    final c = 1 + sinY0 * (2 * n - sinY0);
    final r0 = math.sqrt(c) / n;
    final center = _raw(
      _radians(centerLongitude),
      _radians(centerLatitude),
      n: n,
      c: c,
      r0: r0,
    );
    return _Conic._(
      rotate: _radians(rotate),
      n: n,
      c: c,
      r0: r0,
      scale: scale,
      offset: Offset(
        translate.dx - scale * center.dx,
        translate.dy + scale * center.dy,
      ),
      extent: extent,
    );
  }

  const new _({
    required this._rotate,
    required this._n,
    required this._c,
    required this._r0,
    required this._scale,
    required this._offset,
    required this._extent,
  });

  final double _rotate;
  final double _n;
  final double _c;
  final double _r0;
  final double _scale;

  /// Where the projection's origin lands on screen.
  final Offset _offset;
  final Rect _extent;

  Option<Offset> project(GeoPoint point) {
    // Every rotation is positive and longitudes are at least -180, so only
    // the top needs wrapping back into -180..180.
    var lambda = _radians(point.longitude) + _rotate;
    if (lambda > math.pi) lambda -= 2 * math.pi;
    final raw = _raw(lambda, _radians(point.latitude), n: _n, c: _c, r0: _r0);
    final screen = Offset(
      _offset.dx + _scale * raw.dx,
      _offset.dy - _scale * raw.dy,
    );
    return _extent.contains(screen) ? Some(screen) : const None();
  }

  static Offset _raw(
    double lambda,
    double phi, {
    required double n,
    required double c,
    required double r0,
  }) {
    final r = math.sqrt(c - 2 * n * math.sin(phi)) / n;
    final angle = lambda * n;
    return Offset(r * math.sin(angle), r0 - r * math.cos(angle));
  }

  static double _radians(double degrees) => degrees * math.pi / 180;
}
