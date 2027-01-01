import 'package:wildlog/features/parks/presentation/map/conic_projection.dart';

/// The projections of the parts of the US map. The outlines in
/// `us_state_outlines.g.dart` are drawn with them, so a park's pin lands
/// where its state is.
abstract final class UsProjections {
  // d3's `geoAlbersUsa` with scale 1300 and translate (487.5, 305), which
  // us-atlas draws the states with: three conics side by side.
  static const double _k = 1300;
  static const double _x = 487.5;
  static const double _y = 305;

  /// The 48 states between Canada and Mexico, and DC.
  static final ConicProjection lower48 = ConicProjection(
    rotate: 96,
    centerLongitude: -0.6,
    centerLatitude: 38.7,
    parallels: (29.5, 45.5),
    scale: _k,
    translate: (_x, _y),
  );

  /// Alaska, at 0.35 times the scale of the others.
  static final ConicProjection alaska = ConicProjection(
    rotate: 154,
    centerLongitude: -2,
    centerLatitude: 58.5,
    parallels: (55, 65),
    scale: 0.35 * _k,
    translate: (_x - 0.307 * _k, _y + 0.201 * _k),
  );

  /// Hawaii.
  static final ConicProjection hawaii = ConicProjection(
    rotate: 157,
    centerLongitude: -3,
    centerLatitude: 19.9,
    parallels: (8, 18),
    scale: _k,
    translate: (_x - 0.205 * _k, _y + 0.212 * _k),
  );

  // `geoAlbersUsa` has no territories, so these two are Wildlog's own: conics
  // through the islands, scaled to fill 200 x 160.

  /// American Samoa: Tutuila and Aunu'u, without Manu'a further east.
  static final ConicProjection americanSamoa = ConicProjection(
    rotate: 170.698,
    centerLatitude: -14.3,
    parallels: (-14.4, -14.2),
    scale: 35000,
    translate: (100, 80),
  );

  /// The US Virgin Islands.
  static final ConicProjection virginIslands = ConicProjection(
    rotate: 64.826,
    centerLatitude: 18.045,
    parallels: (17.7, 18.4),
    scale: 10800,
    translate: (100, 80),
  );
}
