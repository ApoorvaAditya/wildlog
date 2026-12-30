import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/presentation/globe/park_globe_layout.dart';
import 'package:wildlog/features/parks/presentation/globe/park_globe_look.dart';
import 'package:world_globe/world_globe.dart';

/// Apple's globe with a dot per park, on iOS and macOS.
class AppleParkGlobe extends HookWidget {
  /// Creates the globe.
  const new({
    required this.layout,
    required this.night,
    required this.onParkSelected,
    super.key,
  });

  /// What to show.
  final ParkGlobeLayout layout;

  /// The colours of the dots.
  final ColorScheme night;

  /// Called with the park under a tap.
  final ValueChanged<Park> onParkSelected;

  static const double _metresPerDegree = 111000;

  /// How far a park's dot reaches, in metres.
  static const double _dotRadius = 30000;

  /// Closer, Apple's tiles get blurry for no gain.
  static const double _closest = 400000;

  @override
  Widget build(BuildContext context) {
    // Only where the parks are matters; their statuses change the looks.
    final parkIds = [for (final (:park, status: _) in layout.parks) park.id];
    final land = useMemoized(
      () => GlobeLand(
        shapes: const [],
        dots: [
          for (final (:park, status: _) in layout.parks)
            (lat: park.location.latitude, lng: park.location.longitude),
        ],
        dotRadius: _dotRadius,
      ),
      [Object.hashAll(parkIds)],
    );
    final looks = useMemoized(
      () => [
        for (final (park: _, :status) in layout.parks)
          _globeLook(parkDotLook(status, night)),
      ],
      [layout, night],
    );
    return WorldGlobe(
      // A new country is a new globe.
      key: ValueKey(Object.hashAll(parkIds)),
      land: land,
      looks: looks,
      start: (
        center: layout.center,
        distance: layout.span * _metresPerDegree * 5.5,
        span: layout.span,
      ),
      closest: _closest,
      covered: EdgeInsets.zero,
      onCreated: (_) {},
      onTap: (point, reach) =>
          layout.parkAt(point.lat, point.lng, reach: reach).map(onParkSelected),
      // The globe turns under a finger instead of the page scrolling.
      gestureRecognizers: const {
        Factory<OneSequenceGestureRecognizer>(EagerGestureRecognizer.new),
      },
    );
  }

  static GlobeLook _globeLook(ParkDotLook look) => (
    fill: look.fill,
    border: look.line,
    borderWidth: look.lineWidth,
    isOnTop: look.order == 3,
  );
}
