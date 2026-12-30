import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/presentation/globe/globe_frame.dart';
import 'package:wildlog/features/parks/presentation/globe/globe_page.dart';
import 'package:wildlog/features/parks/presentation/globe/park_globe_layout.dart';
import 'package:wildlog/features/parks/presentation/globe/park_globe_look.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// A globe for platforms without Apple's: MapLibre in a web page that ships
/// with the app, with NASA's picture of the Earth at night.
class WebParkGlobe extends HookWidget {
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

  @override
  Widget build(BuildContext context) {
    // ignore: close_sinks (the hook closes it)
    final messages = useStreamController<String>();
    final canShow = GlobeFrame.canShow;
    final page = useState(
      canShow ? const GlobePage.loading() : const GlobePage.failed(),
    );
    final load = page.value.listening;
    final isShown = page.value.isInSight;
    final animate = !MediaQuery.disableAnimationsOf(context);
    final latest = useRef(layout)..value = layout;
    void send(String type, Map<String, Object?> body) =>
        messages.add(jsonEncode({'type': type, ...body}));

    useEffect(() {
      if (load.isSome()) send('parks', {'parks': _geoJson(layout, night)});
      return null;
    }, [load, layout, night]);
    final country = layout.parks.first.park.country;
    useEffect(() {
      if (load.isSome()) {
        send('turn', {
          'lat': layout.center.lat,
          'lng': layout.center.lng,
          'span': layout.span,
          'animate': animate && isShown,
        });
      }
      return null;
    }, [load, country]);

    void onMessage(String text) {
      switch (decodeJsonObject(text).toNullable()) {
        case {'type': 'ready'}:
          page.value = page.value.ready();
        case {'type': 'shown'}:
          page.value = page.value.shown();
        case {'type': 'failed'}:
          page.value = page.value.failedToShow();
        case {
          'type': 'tap',
          'lat': final num lat,
          'lng': final num lng,
          'reach': final num reach,
        }:
          latest.value
              .parkAt(lat.toDouble(), lng.toDouble(), reach: reach.toDouble())
              .map(onParkSelected);
        case _:
      }
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        if (canShow)
          GlobeFrame(messages: messages.stream, onMessage: onMessage),
        // The globe is bare until its parks are there.
        IgnorePointer(
          child: AnimatedOpacity(
            opacity: isShown ? 0 : 1,
            duration: animate
                ? const Duration(milliseconds: 500)
                : Duration.zero,
            child: ColoredBox(
              color: globeSpace,
              child: switch (page.value) {
                GlobePageFailed() => Padding(
                  padding: EdgeInsets.all(context.spacing.lg),
                  child: Center(
                    child: Text(
                      context.l10n.parkGlobeUnavailable,
                      textAlign: TextAlign.center,
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: night.onSurface,
                      ),
                    ),
                  ),
                ),
                GlobePageLoading() || GlobePageRunning() => null,
              },
            ),
          ),
        ),
      ],
    );
  }

  static String _css(Color color) {
    int channel(double value) => (value * 255).round();
    return 'rgba(${channel(color.r)}, ${channel(color.g)}, '
        '${channel(color.b)}, ${color.a})';
  }

  static Map<String, Object?> _geoJson(
    ParkGlobeLayout layout,
    ColorScheme night,
  ) => {
    'type': 'FeatureCollection',
    'features': [
      for (final (:park, :status) in layout.parks)
        if (parkDotLook(status, night) case final look)
          {
            'type': 'Feature',
            'properties': {
              'id': park.id.value,
              'name': park.name.value,
              'fill': _css(look.fill),
              'line': _css(look.line),
              'width': look.lineWidth,
              'radius': look.radius,
              'order': look.order,
            },
            'geometry': {
              'type': 'Point',
              'coordinates': [park.location.longitude, park.location.latitude],
            },
          },
    ],
  };
}
