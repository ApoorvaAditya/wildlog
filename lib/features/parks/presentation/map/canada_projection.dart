import 'package:wildlog/features/parks/presentation/map/conic_projection.dart';

/// The projection of the map of Canada: the Lambert conformal conic that
/// maps of the whole country usually have, with standard parallels at 49 and
/// 77 degrees north. The outlines in `ca_province_outlines.g.dart` are drawn
/// with it, so a park's pin lands where its province is.
final ConicProjection canadaProjection = ConicProjection.conformal(
  rotate: 95,
  centerLatitude: 62,
  parallels: (49, 77),
  scale: 1150,
  translate: (429, 442),
);
