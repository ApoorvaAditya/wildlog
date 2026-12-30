import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:world_globe/world_globe.dart';

const GlobeLook _dark = (
  fill: Color(0xFF101010),
  border: Color(0xFF202020),
  borderWidth: 0.5,
  isOnTop: false,
);
const GlobeLook _selected = (
  fill: Color(0x80FF0000),
  border: Color(0xFFFFFFFF),
  borderWidth: 1.8,
  isOnTop: true,
);

void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  final land = GlobeLand(
    shapes: const [
      [
        [
          [(lat: 0, lng: 0), (lat: 0, lng: 9), (lat: 9, lng: 0)],
        ],
      ],
    ],
    dots: const [(lat: 3, lng: 73)],
    dotRadius: 24000,
  );
  const start = (center: (lat: 20.0, lng: 80.0), distance: 32e6, span: 0.0);

  var views = <Map<Object?, Object?>>[];
  var told = <MethodCall>[];
  var controllers = <WorldGlobeController>[];
  var taps = <(GlobePoint, double)>[];
  // Holds back the view, for as long as a test wants.
  Completer<void>? making;
  setUp(() {
    making = null;
    views = [];
    told = [];
    controllers = [];
    taps = [];
    messenger.setMockMethodCallHandler(SystemChannels.platform_views, (
      call,
    ) async {
      if (call.arguments
          case {'id': final int id, 'params': final Uint8List params}
          when call.method == 'create') {
        views.add({
          'id': id,
          ...?const StandardMessageCodec().decodeMessage(
            // Lists of numbers must start at a round address.
            ByteData.sublistView(Uint8List.fromList(params)),
          ) as Map<Object?, Object?>?,
        });
        messenger.setMockMethodCallHandler(
          MethodChannel('world_globe/$id'),
          (call) async => told.add(call),
        );
        if (making case final making?) await making.future;
      }
      return null;
    });
  });

  Widget globe({
    List<GlobeLook> looks = const [_dark, _dark],
    EdgeInsets covered = EdgeInsets.zero,
  }) => Directionality(
    textDirection: TextDirection.ltr,
    child: WorldGlobe(
      land: land,
      looks: looks,
      start: start,
      closest: 1200000,
      covered: covered,
      onCreated: controllers.add,
      onTap: (point, reach) => taps.add((point, reach)),
    ),
  );

  Future<void> say(String method, Object arguments) =>
      messenger.handlePlatformMessage(
        'world_globe/${views.single['id']}',
        const StandardMethodCodec().encodeMethodCall(
          MethodCall(method, arguments),
        ),
        (_) {},
      );

  const apple = TargetPlatformVariant({
    TargetPlatform.iOS,
    TargetPlatform.macOS,
  });

  testWidgets('hands over everything when the view is made', (tester) async {
    await tester.pumpWidget(
      globe(
        looks: const [_selected, _dark],
        covered: const EdgeInsets.fromLTRB(1, 2, 3, 4),
      ),
    );
    await tester.pumpAndSettle();

    final isMac = defaultTargetPlatform == TargetPlatform.macOS;
    expect(find.byType(AppKitView), isMac ? findsOne : findsNothing);
    expect(find.byType(UiKitView), isMac ? findsNothing : findsOne);
    final view = views.single;
    expect(view, containsPair('dots', [3, 73]));
    expect(view['fills'], [0x80FF0000, 0xFF101010].map(_signed));
    expect(view['borders'], [0xFFFFFFFF, 0xFF202020].map(_signed));
    expect(view['widths'], [1.8, 0.5]);
    expect(view['onTop'], [0]);
    expect(view['closest'], 1200000);
    expect(view['covered'], [1, 2, 3, 4]);
    expect(view['camera'], {
      'lat': 20,
      'lng': 80,
      'distance': 32e6,
      'span': 0,
      'animated': false,
    });
    expect(told, isEmpty);
    expect(controllers, hasLength(1));
  }, variant: apple);

  testWidgets('tells only what changed, all looks at once', (tester) async {
    await tester.pumpWidget(globe());
    await tester.pumpAndSettle();

    await tester.pumpWidget(globe());
    expect(told, isEmpty);

    await tester.pumpWidget(globe(looks: const [_selected, _selected]));
    expect(told.single.method, 'paint');
    expect(told.single.arguments, containsPair('onTop', [0, 1]));

    told.clear();
    await tester.pumpWidget(
      globe(
        looks: const [_selected, _selected],
        covered: const EdgeInsets.only(bottom: 300),
      ),
    );
    expect(told.single.method, 'cover');
    expect(told.single.arguments, [0, 0, 0, 300]);
  }, variant: apple);

  testWidgets('catches up on what changed while the view was made', (
    tester,
  ) async {
    final ready = Completer<void>();
    making = ready;
    await tester.pumpWidget(globe());
    await tester.pumpWidget(
      globe(
        looks: const [_dark, _selected],
        covered: const EdgeInsets.only(left: 432),
      ),
    );
    expect(told, isEmpty);
    ready.complete();
    await tester.pumpAndSettle();
    expect(told.map((call) => call.method), ['paint', 'cover']);
    expect(told.first.arguments, containsPair('onTop', [1]));
    expect(told.last.arguments, [432, 0, 0, 0]);
  }, variant: apple);

  testWidgets('moves and zooms the camera', (tester) async {
    await tester.pumpWidget(globe());
    await tester.pumpAndSettle();
    controllers.single
      ..move((center: (lat: 1, lng: 2), distance: 3, span: 4), isAnimated: true)
      ..zoom(2, isAnimated: false);
    expect(told.first.method, 'move');
    expect(told.first.arguments, {
      'lat': 1,
      'lng': 2,
      'distance': 3,
      'span': 4,
      'animated': true,
    });
    expect(told.last.method, 'zoom');
    expect(told.last.arguments, {'times': 2, 'animated': false});
  }, variant: apple);

  testWidgets('passes on taps until it is gone', (tester) async {
    await tester.pumpWidget(globe());
    await tester.pumpAndSettle();
    await say('tap', {'lat': 3.5, 'lng': 73.5, 'reach': 1.5});
    await say('tap', 'nonsense');
    expect(taps, [((lat: 3.5, lng: 73.5), 1.5)]);

    await tester.pumpWidget(const SizedBox());
    await say('tap', {'lat': 3.5, 'lng': 73.5, 'reach': 1.5});
    expect(taps, hasLength(1));
  }, variant: apple);
}

/// Colours travel as signed 32 bits.
int _signed(int color) => color.toSigned(32);
