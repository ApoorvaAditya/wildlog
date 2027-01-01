import 'dart:math' as math;

/// An Albers (conic equal-area) projection, as in d3's `geoConicEqualArea`.
///
/// Plain Dart without `dart:ui`, so that `tool/generate_us_map.dart` draws
/// outlines with the same code that places the pins.
final class ConicProjection {
  /// The projection with its standard [parallels], turned by [rotate]
  /// degrees of longitude, that draws the center at [translate] with [scale]
  /// units to the radian. [centerLongitude] is counted from the rotated
  /// meridian.
  factory({
    required double rotate,
    required double centerLatitude,
    required (double, double) parallels,
    required double scale,
    required (double, double) translate,
    double centerLongitude = 0,
  }) {
    final sinY0 = math.sin(_radians(parallels.$1));
    final n = (sinY0 + math.sin(_radians(parallels.$2))) / 2;
    final c = 1 + sinY0 * (2 * n - sinY0);
    final r0 = math.sqrt(c) / n;
    final (x, y) = _raw(
      _radians(centerLongitude),
      _radians(centerLatitude),
      n: n,
      c: c,
      r0: r0,
    );
    return ConicProjection._(
      rotate: _radians(rotate),
      n: n,
      c: c,
      r0: r0,
      scale: scale,
      offset: (translate.$1 - scale * x, translate.$2 + scale * y),
    );
  }

  const new _({
    required this._rotate,
    required this._n,
    required this._c,
    required this._r0,
    required this._scale,
    required this._offset,
  });

  final double _rotate;
  final double _n;
  final double _c;
  final double _r0;
  final double _scale;

  /// Where the projection's origin is drawn.
  final (double, double) _offset;

  /// Where the point at [latitude] and [longitude], in degrees, is drawn:
  /// `x` to the right and `y` down.
  (double, double) place({
    required double latitude,
    required double longitude,
  }) {
    final turned = _radians(longitude) + _rotate;
    // Back into -180..180 degrees, for what lies past the antimeridian.
    final lambda =
        turned - 2 * math.pi * ((turned + math.pi) / (2 * math.pi)).floor();
    final (x, y) = _raw(lambda, _radians(latitude), n: _n, c: _c, r0: _r0);
    return (_offset.$1 + _scale * x, _offset.$2 - _scale * y);
  }

  static (double, double) _raw(
    double lambda,
    double phi, {
    required double n,
    required double c,
    required double r0,
  }) {
    final r = math.sqrt(c - 2 * n * math.sin(phi)) / n;
    final angle = lambda * n;
    return (r * math.sin(angle), r0 - r * math.cos(angle));
  }

  static double _radians(double degrees) => degrees * math.pi / 180;
}
