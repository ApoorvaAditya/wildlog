import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/presentation/map/map_camera.dart';
import 'package:wildlog/features/parks/presentation/map/park_map_layout.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_map_painter.dart';
import 'package:wildlog/theme/theme_context.dart';

/// A [MapCamera] that gestures and buttons move. Made by [useMapZoom].
final class MapZoom {
  const new _(this._camera, this._flight, this._route);

  final ValueNotifier<MapCamera> _camera;
  final AnimationController _flight;
  final ObjectRef<({MapCamera from, MapCamera to})> _route;

  /// What the map shows now.
  ValueListenable<MapCamera> get camera => _camera;

  /// Where the camera is, or where it is going.
  MapCamera get _destination =>
      _flight.isAnimating ? _route.value.to : _camera.value;

  /// Shows [target] at once.
  void jumpTo(MapCamera target) {
    _flight.stop();
    _camera.value = target;
  }

  /// Moves to [target] in a moment.
  void glideTo(MapCamera target) {
    _route.value = (from: _camera.value, to: target);
    _flight.forward(from: 0);
  }

  /// Goes one step closer to what is at [at], a fraction of the view.
  void zoomIn({Offset at = MapCamera.center}) =>
      glideTo(_destination.zoomedIn(at: at));

  /// Goes one step back.
  void zoomOut() => glideTo(_destination.zoomedOut());

  void _advance() {
    final (:from, :to) = _route.value;
    _camera.value = MapCamera.lerp(
      from,
      to,
      Curves.easeInOut.transform(_flight.value),
    );
  }
}

/// A [MapZoom] that starts at the whole map. It lasts as long as the widget,
/// which a lazy list keeps when it scrolls away.
MapZoom useMapZoom() {
  useAutomaticKeepAlive();
  final camera = useValueNotifier(MapCamera.whole);
  final flight = useAnimationController(
    duration: const Duration(milliseconds: 250),
  );
  final route = useRef((from: MapCamera.whole, to: MapCamera.whole));
  final zoom = useMemoized(() => MapZoom._(camera, flight, route), [
    camera,
    flight,
    route,
  ]);
  useEffect(() {
    flight.addListener(zoom._advance);
    return () => flight.removeListener(zoom._advance);
  }, [flight, zoom]);
  return zoom;
}

/// A map that two fingers zoom, a double tap zooms in on, and one finger
/// moves while it is zoomed. While the whole map shows, one finger is left to
/// the page, which can then scroll. Tapping a pin calls [onParkSelected].
///
/// Screen readers can't use it: give it a label and another way to do the
/// same.
class ZoomableParkMap extends HookWidget {
  /// Creates the map of [layout], seen through [zoom].
  const new({
    required this.layout,
    required this.zoom,
    required this.onParkSelected,
    super.key,
  });

  /// What to draw.
  final MapAreaLayout layout;

  /// Which part of it shows.
  final MapZoom zoom;

  /// Called with the park whose pin was tapped.
  final ValueChanged<Park> onParkSelected;

  /// How far from a pin, in logical pixels, a tap still hits it.
  static const double tapRadius = 24;

  @override
  Widget build(BuildContext context) {
    final camera = zoom.camera;
    final isZoomed = useListenableSelector(camera, () => camera.value.isZoomed);
    final doubleTap = useRef(MapCamera.center);
    final grip = useRef((camera: MapCamera.whole, at: MapCamera.center));
    final touchSlop =
        MediaQuery.maybeGestureSettingsOf(context)?.touchSlop ?? kTouchSlop;

    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;
        Offset inView(Offset point) =>
            point.scale(1 / size.width, 1 / size.height);

        return Listener(
          onPointerSignal: (event) {
            // Pinching a trackpad in a browser.
            if (event is! PointerScaleEvent) return;
            final at = inView(event.localPosition);
            GestureBinding.instance.pointerSignalResolver.register(
              event,
              (_) => zoom.jumpTo(
                camera.value.moved(from: at, to: at, scale: event.scale),
              ),
            );
          },
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapUp: (details) {
              final hit = layout.parkAt(
                details.localPosition,
                radius: tapRadius,
                size: size,
                camera: camera.value,
              );
              if (hit case Some(value: final park)) onParkSelected(park);
            },
            onDoubleTapDown: (details) =>
                doubleTap.value = inView(details.localPosition),
            // From as close as it gets, back to the whole map.
            onDoubleTap: () => camera.value.canZoomIn
                ? zoom.zoomIn(at: doubleTap.value)
                : zoom.glideTo(MapCamera.whole),
            child: RawGestureDetector(
              gestures: {
                _MapScaleRecognizer:
                    GestureRecognizerFactoryWithHandlers<_MapScaleRecognizer>(
                      _MapScaleRecognizer.new,
                      (recognizer) => recognizer
                        // A page that scrolls claims a finger once it has
                        // moved by the touch slop. Scaling waits for twice
                        // its own: half of it draws level, and the map, which
                        // lies on top, is asked first. The whole map has
                        // nowhere to go, so it never claims one finger.
                        ..gestureSettings = DeviceGestureSettings(
                          touchSlop: isZoomed ? touchSlop / 2 : double.infinity,
                        )
                        ..onStart = (details) {
                          zoom.jumpTo(camera.value);
                          grip.value = (
                            camera: camera.value,
                            at: inView(details.localFocalPoint),
                          );
                        }
                        ..onUpdate = (details) {
                          zoom.jumpTo(
                            grip.value.camera.moved(
                              from: grip.value.at,
                              to: inView(details.localFocalPoint),
                              scale: details.scale,
                            ),
                          );
                        }
                        ..onEnd = (details) {
                          final settled = camera.value.settled;
                          if (details.pointerCount == 0 &&
                              settled != camera.value) {
                            zoom.glideTo(settled);
                          }
                        },
                    ),
              },
              excludeFromSemantics: true,
              child: RepaintBoundary(
                child: CustomPaint(
                  size: size,
                  painter: ParkMapPainter(
                    layout: layout,
                    colors: context.colorScheme,
                    camera: camera,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// A [ScaleGestureRecognizer] that claims two fingers at once. Waiting, as
/// the original does, would let a page that scrolls take a pinch whose
/// fingers move up or down.
class _MapScaleRecognizer extends ScaleGestureRecognizer {
  @override
  void handleEvent(PointerEvent event) {
    super.handleEvent(event);
    // Only for fingers: scrolling on a trackpad counts as two pointers.
    if (event is PointerDownEvent && pointerCount > 1) {
      resolve(GestureDisposition.accepted);
    }
  }
}
