import 'dart:math';

import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';

/// A park on the globe and its status.
typedef GlobePark = ({Park park, ParkStatus status});

/// What the globe shows for an overview: every park where it lies, and where
/// to look first. Works for any country, because nothing is projected.
final class ParkGlobeLayout {
  /// Lays out [overview].
  factory of(ParkOverview overview) {
    final parks = [
      for (final park in overview.catalog.parks.items)
        (park: park, status: overview.statusOf(park)),
    ];
    final lats = [
      for (final (:park, status: _) in parks) park.location.latitude,
    ]..sort();
    final lngs = [
      for (final (:park, status: _) in parks) park.location.longitude,
    ]..sort();
    // The middle of most parks: one far island does not move the camera.
    double at(List<double> sorted, double part) =>
        sorted[((sorted.length - 1) * part).round()];
    final lat = at(lats, 0.5);
    final spread = max(
      at(lats, 0.9) - at(lats, 0.1),
      (at(lngs, 0.9) - at(lngs, 0.1)) * cos(lat * pi / 180),
    );
    return ParkGlobeLayout._(
      parks: parks,
      center: (lat: lat.clamp(-_maxTilt, _maxTilt), lng: at(lngs, 0.5)),
      span: (spread * 1.4).clamp(_minSpan, _maxSpan),
    );
  }

  new _({required this.parks, required this.center, required this.span});

  /// Every park, in catalog order.
  final List<GlobePark> parks;

  /// Where the globe looks first, in degrees.
  final ({double lat, double lng}) center;

  /// How many degrees fit around [center] at first.
  final double span;

  static const double _maxTilt = 60;
  static const double _minSpan = 8;
  static const double _maxSpan = 120;

  /// The park nearest to the point at [lat], [lng] and no further than
  /// [reach] degrees, or `None`.
  Option<Park> parkAt(double lat, double lng, {required double reach}) {
    GlobePark? best;
    var bestDistance = reach;
    for (final candidate in parks) {
      final distance = _distance(candidate.park, lat, lng);
      if (distance <= bestDistance) {
        best = candidate;
        bestDistance = distance;
      }
    }
    return Option.fromNullable(best?.park);
  }

  /// In degrees; good enough for the few that a finger covers.
  static double _distance(Park park, double lat, double lng) {
    final across = (park.location.longitude - lng).abs();
    final east = min(across, 360 - across) * cos(lat * pi / 180);
    final north = park.location.latitude - lat;
    return sqrt(east * east + north * north);
  }
}
