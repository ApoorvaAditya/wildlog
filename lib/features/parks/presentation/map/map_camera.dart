import 'dart:math' as math;
import 'dart:ui' show Offset;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'map_camera.freezed.dart';

/// Which part of a map shows: always between the whole map and
/// [closestZoom] times closer, and never past the map's edges.
///
/// Points are fractions of the width and height, of the map (`0, 0` is its
/// top left corner) or of the view it is seen in, so a camera does not depend
/// on the size of the screen.
@Freezed(copyWith: false)
abstract class MapCamera with _$MapCamera {
  const new _();

  /// [origin] is the map point in the view's top left corner, and [span]
  /// the fraction of the map that shows in each direction.
  const factory _internal({required Offset origin, required double span}) =
      _MapCamera;

  /// The camera closest to all of [points] (map fractions) that leaves room
  /// around them; [whole] when there are none.
  static MapCamera around(Iterable<Offset> points) {
    if (points.isEmpty) return whole;
    final xs = points.map((p) => p.dx);
    final ys = points.map((p) => p.dy);
    final (left, right) = (xs.reduce(math.min), xs.reduce(math.max));
    final (top, bottom) = (ys.reduce(math.min), ys.reduce(math.max));
    const margin = 0.06;
    final span = math.max(right - left, bottom - top) + 2 * margin;
    return _onMap(Offset(left + right - span, top + bottom - span) / 2, span);
  }

  /// The camera on the way from [from] to [to], at [t] between 0 and 1. What
  /// both show in the same place stays there on the way.
  static MapCamera lerp(MapCamera from, MapCamera to, double t) => _onMap(
    from.origin + (to.origin - from.origin) * t,
    from.span + (to.span - from.span) * t,
  );

  /// The whole map.
  static const MapCamera whole = MapCamera._internal(
    origin: Offset.zero,
    span: 1,
  );

  /// How many times closer than [whole] the map can be seen.
  static const double closestZoom = 8;

  /// How much closer [zoomedIn] goes.
  static const double step = 2;

  /// A zoom below this, left behind by a pinch, is as good as [whole].
  static const double _nearlyWhole = 1.1;

  /// How many times closer than [whole] this is.
  double get zoom => 1 / span;

  /// Whether a part of the map is out of view.
  bool get isZoomed => span < 1;

  /// Whether the map can be seen from closer.
  bool get canZoomIn => zoom < closestZoom;

  /// Where the map point [onMap] is in the view.
  Offset toView(Offset onMap) => (onMap - origin) / span;

  /// Which map point is at [inView].
  Offset toMap(Offset inView) => origin + inView * span;

  /// Zoomed by [scale] and moved so that the map point seen at [from] is
  /// then at [to], as far as the map's edges allow.
  MapCamera moved({
    required Offset from,
    required Offset to,
    double scale = 1,
  }) {
    final next = (span / scale).clamp(1 / closestZoom, 1.0);
    return _onMap(toMap(from) - to * next, next);
  }

  /// One [step] closer, keeping what is at [at] (a view fraction) in place.
  MapCamera zoomedIn({Offset at = center}) =>
      moved(from: at, to: at, scale: step);

  /// One [step] further away, keeping the middle in place.
  MapCamera zoomedOut() => moved(from: center, to: center, scale: 1 / step);

  /// This camera, or [whole] when it is hardly any closer.
  MapCamera get settled => zoom < _nearlyWhole ? whole : this;

  /// The middle of the view.
  static const Offset center = Offset(0.5, 0.5);
}

/// The camera with [origin] and [span], moved back onto the map.
MapCamera _onMap(Offset origin, double span) {
  final kept = span.clamp(1 / MapCamera.closestZoom, 1.0);
  return MapCamera._internal(
    origin: Offset(origin.dx.clamp(0, 1 - kept), origin.dy.clamp(0, 1 - kept)),
    span: kept,
  );
}
