import 'dart:math' as math;

/// A conic projection, as in d3: Albers (equal-area) or Lambert conformal.
///
/// Plain Dart without `dart:ui`, so that the map generators in `tool/` draw
/// outlines with the same code that places the pins.
final class ConicProjection {
  /// An Albers projection, d3's `geoConicEqualArea`, with its standard
  /// [parallels], turned by [rotate] degrees of longitude, that draws the
  /// center at [translate] with [scale] units to the radian.
  /// [centerLongitude] is counted from the rotated meridian.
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
    return ConicProjection._(
      rotate: _radians(rotate),
      n: n,
      radius: (phi) => math.sqrt(c - 2 * n * math.sin(phi)) / n,
      scale: scale,
      center: (_radians(centerLongitude), _radians(centerLatitude)),
      translate: translate,
    );
  }

  /// A Lambert conformal projection, d3's `geoConicConformal`: shapes stay
  /// true, also far north of the [parallels]. The rest is as in the Albers
  /// one, with the center on the rotated meridian.
  factory conformal({
    required double rotate,
    required double centerLatitude,
    required (double, double) parallels,
    required double scale,
    required (double, double) translate,
  }) {
    final y0 = _radians(parallels.$1);
    final y1 = _radians(parallels.$2);
    double t(double phi) => math.tan(math.pi / 4 + phi / 2);
    final n = math.log(math.cos(y0) / math.cos(y1)) / math.log(t(y1) / t(y0));
    final f = math.cos(y0) * math.pow(t(y0), n) / n;
    return ConicProjection._(
      rotate: _radians(rotate),
      n: n,
      radius: (phi) => f / math.pow(t(phi), n),
      scale: scale,
      center: (0, _radians(centerLatitude)),
      translate: translate,
    );
  }

  factory _({
    required double rotate,
    required double n,
    required double Function(double phi) radius,
    required double scale,
    required (double, double) center,
    required (double, double) translate,
  }) {
    final (x, y) = _raw(center.$1, center.$2, n: n, radius: radius);
    return ConicProjection._at(
      rotate: rotate,
      n: n,
      radius: radius,
      scale: scale,
      offset: (translate.$1 - scale * x, translate.$2 + scale * y),
    );
  }

  const new _at({
    required this._rotate,
    required this._n,
    required this._radius,
    required this._scale,
    required this._offset,
  });

  final double _rotate;
  final double _n;

  /// How far from the tip of the cone a latitude is drawn.
  final double Function(double phi) _radius;
  final double _scale;

  /// Where the tip of the cone is drawn.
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
    final (x, y) = _raw(lambda, _radians(latitude), n: _n, radius: _radius);
    return (_offset.$1 + _scale * x, _offset.$2 - _scale * y);
  }

  static (double, double) _raw(
    double lambda,
    double phi, {
    required double n,
    required double Function(double phi) radius,
  }) {
    final r = radius(phi);
    final angle = lambda * n;
    return (r * math.sin(angle), -r * math.cos(angle));
  }

  static double _radians(double degrees) => degrees * math.pi / 180;
}
