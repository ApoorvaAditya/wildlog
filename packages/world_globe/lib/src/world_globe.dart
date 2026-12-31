import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:world_globe/src/globe_land.dart';
import 'package:world_globe/src/globe_look.dart';

/// Where the camera is, or should go.
typedef GlobeCamera = ({
  GlobePoint center,

  /// Metres from the ground. The camera stops earlier where the land would get
  /// blurred.
  double distance,

  /// How many degrees must be in sight, zero for none. For these the camera
  /// goes as far as it takes.
  double span,
});

/// Apple's realistic globe with coloured land and dots, on iOS and macOS.
///
/// A new list of [looks] shows as a whole within a frame or two, however many
/// of them changed.
class WorldGlobe extends HookWidget {
  /// Creates the globe.
  const new({
    required this.land,
    required this.looks,
    required this.start,
    required this.closest,
    required this.covered,
    required this.onCreated,
    required this.onTap,
    this.gestureRecognizers = const {},
    super.key,
  });

  /// The shapes and dots. Another [land] later has no effect.
  final GlobeLand land;

  /// One look for each shape, then one for each dot. The same list means that
  /// nothing changed.
  final List<GlobeLook> looks;

  /// The camera at first.
  final GlobeCamera start;

  /// The shortest distance people can zoom to, in metres.
  final double closest;

  /// Edges that something else covers. Only on iOS.
  final EdgeInsets covered;

  /// Called once, with what moves the camera.
  final ValueChanged<WorldGlobeController> onCreated;

  /// Called with a tapped point and how many degrees the finger covers.
  final void Function(GlobePoint point, double reach) onTap;

  /// Gestures the globe takes before anything around it, such as a list
  /// that would scroll.
  final Set<Factory<OneSequenceGestureRecognizer>> gestureRecognizers;

  @override
  Widget build(BuildContext context) {
    final channel = useRef<Option<MethodChannel>>(const None());
    // The widget as it is now, for calls that come later.
    final latest = useRef(this)..value = this;
    void send(String method, Object arguments) => channel.value.map(
      (channel) => unawaited(channel.invokeMethod<void>(method, arguments)),
    );
    final parameters = useMemoized(
      () => {
        ...land.message,
        ...looks.message,
        'camera': _message(start, isAnimated: false),
        'closest': closest,
        'covered': _insets(covered),
      },
    );
    final first = useMemoized(() => (looks: looks, covered: covered));
    useEffect(() {
      send('paint', looks.message);
      return null;
    }, [looks]);
    useEffect(() {
      send('cover', _insets(covered));
      return null;
    }, [covered]);
    useEffect(
      () =>
          () => channel.value.map(
            (channel) => channel.setMethodCallHandler(null),
          ),
      const [],
    );

    void onViewCreated(int id) {
      final created = MethodChannel('$_type/$id')
        ..setMethodCallHandler((call) async {
          if (call.arguments case {
            'lat': final double lat,
            'lng': final double lng,
            'reach': final double reach,
          }) {
            latest.value.onTap((lat: lat, lng: lng), reach);
          }
        });
      channel.value = Some(created);
      // What changed while the view was made.
      final WorldGlobe(:looks, :covered) = latest.value;
      if (!identical(looks, first.looks)) send('paint', looks.message);
      if (covered != first.covered) send('cover', _insets(covered));
      latest.value.onCreated(WorldGlobeController._(send));
    }

    return defaultTargetPlatform == TargetPlatform.macOS
        ? AppKitView(
            viewType: _type,
            gestureRecognizers: gestureRecognizers,
            creationParams: parameters,
            creationParamsCodec: const StandardMessageCodec(),
            onPlatformViewCreated: onViewCreated,
          )
        : UiKitView(
            viewType: _type,
            gestureRecognizers: gestureRecognizers,
            creationParams: parameters,
            creationParamsCodec: const StandardMessageCodec(),
            onPlatformViewCreated: onViewCreated,
          );
  }
}

/// Moves the camera of a [WorldGlobe].
class WorldGlobeController {
  const new _(this._send);

  final void Function(String method, Object arguments) _send;

  /// Goes to [camera].
  void move(GlobeCamera camera, {required bool isAnimated}) =>
      _send('move', _message(camera, isAnimated: isAnimated));

  /// Gets [times] closer, or farther away below one, within the limits.
  void zoom(double times, {required bool isAnimated}) =>
      _send('zoom', {'times': times, 'animated': isAnimated});
}

const _type = 'world_globe';

Map<String, Object> _message(GlobeCamera camera, {required bool isAnimated}) =>
    {
      'lat': camera.center.lat,
      'lng': camera.center.lng,
      'distance': camera.distance,
      'span': camera.span,
      'animated': isAnimated,
    };

List<double> _insets(EdgeInsets insets) => [
  insets.left,
  insets.top,
  insets.right,
  insets.bottom,
];
