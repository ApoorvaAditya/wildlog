import 'package:dartproptest/dartproptest.dart' show Gen, forAll;
import 'package:flutter_test/flutter_test.dart';
import 'package:wildlog/features/parks/presentation/map/map_camera.dart';

Matcher _near(Offset expected) => isA<Offset>()
    .having((o) => o.dx, 'dx', closeTo(expected.dx, 1e-9))
    .having((o) => o.dy, 'dy', closeTo(expected.dy, 1e-9));

void main() {
  test('starts at the whole map, where there is nothing to zoom out of', () {
    expect(MapCamera.whole.zoom, 1);
    expect(MapCamera.whole.isZoomed, isFalse);
    expect(MapCamera.whole.canZoomIn, isTrue);
    expect(MapCamera.whole.zoomedOut(), MapCamera.whole);
  });

  test('zooming in keeps the point in place, up to the closest zoom', () {
    const at = Offset(0.25, 0.6);
    final closer = MapCamera.whole.zoomedIn(at: at);
    expect(closer.zoom, 2);
    expect(closer.isZoomed, isTrue);
    expect(closer.toMap(at), _near(at));
    expect(closer.toView(at), _near(at));

    final closest = closer.zoomedIn().zoomedIn().zoomedIn().zoomedIn();
    expect(closest.zoom, MapCamera.closestZoom);
    expect(closest.canZoomIn, isFalse);
    expect(closest.zoomedOut().zoom, MapCamera.closestZoom / 2);
  });

  test('moves with the finger, but not past the edge', () {
    final zoomed = MapCamera.whole.zoomedIn();
    final dragged = zoomed.moved(
      from: const Offset(0.5, 0.5),
      to: const Offset(0.6, 0.4),
    );
    expect(dragged.zoom, 2);
    expect(
      dragged.toView(zoomed.toMap(const Offset(0.5, 0.5))),
      _near(const Offset(0.6, 0.4)),
    );
    final atEdge = zoomed.moved(from: Offset.zero, to: const Offset(5, 5));
    expect(atEdge.toMap(Offset.zero), Offset.zero);
    // The whole map has nowhere to go.
    expect(
      MapCamera.whole.moved(from: Offset.zero, to: const Offset(0.5, 0.5)),
      MapCamera.whole,
    );
  });

  test('around shows every point', () {
    const points = [Offset(0.3, 0.3), Offset(0.6, 0.4), Offset(0.5, 0.45)];
    final camera = MapCamera.around(points);
    expect(camera.zoom, greaterThan(2));
    for (final point in points) {
      final seen = camera.toView(point);
      expect(seen.dx, inInclusiveRange(0, 1));
      expect(seen.dy, inInclusiveRange(0, 1));
    }
    expect(MapCamera.around(const []), MapCamera.whole);
  });

  test('a flight goes from one camera to the other', () {
    final to = MapCamera.whole.zoomedIn(at: const Offset(0.2, 0.2));
    expect(MapCamera.lerp(MapCamera.whole, to, 0), MapCamera.whole);
    expect(MapCamera.lerp(MapCamera.whole, to, 1), to);
    // What stays in place at both ends stays there on the way.
    expect(
      MapCamera.lerp(MapCamera.whole, to, 0.4).toView(const Offset(0.2, 0.2)),
      _near(const Offset(0.2, 0.2)),
    );
  });

  test('a zoom left just above the whole map settles on it', () {
    MapCamera at(double scale) => MapCamera.whole.moved(
      from: MapCamera.center,
      to: MapCamera.center,
      scale: scale,
    );
    expect(at(1.05).settled, MapCamera.whole);
    expect(at(1.5).settled, at(1.5));
  });

  test('never leaves the map, whatever the gesture', () {
    forAll<void Function(int, int, int, int)>(
      (int fromX, int toX, int toY, int scale) {
        final camera = MapCamera.whole
            .zoomedIn(at: Offset(fromX / 100, 0.5))
            .moved(
              from: Offset(fromX / 100, 0.3),
              to: Offset(toX / 100, toY / 100),
              scale: scale / 100,
            );
        final start = camera.toMap(Offset.zero);
        final end = camera.toMap(const Offset(1, 1));
        expect(camera.zoom, inInclusiveRange(1, MapCamera.closestZoom));
        expect(start.dx, greaterThanOrEqualTo(0));
        expect(start.dy, greaterThanOrEqualTo(0));
        expect(end.dx, lessThanOrEqualTo(1 + 1e-9));
        expect(end.dy, lessThanOrEqualTo(1 + 1e-9));
      },
      [
        Gen.interval(0, 100),
        Gen.interval(-500, 500),
        Gen.interval(-500, 500),
        Gen.interval(1, 2000),
      ],
    );
  });
}
