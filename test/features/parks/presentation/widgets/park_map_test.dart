import 'package:flutter/gestures.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/map/country_map.dart';
import 'package:wildlog/features/parks/presentation/map/map_camera.dart';
import 'package:wildlog/features/parks/presentation/map/park_map_layout.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_map.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_map_painter.dart';
import 'package:wildlog/features/parks/presentation/widgets/zoomable_park_map.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../../helpers/pump_app.dart';
import '../../helpers.dart';

/// Canyonlands and Arches, 5 pixels apart on the map of a phone.
final List<Park> _utah = [
  parkOf(
    id: 'arches',
    name: 'Arches',
    latitude: 38.68,
    longitude: -109.57,
    npsCode: 'arch',
  ),
  parkOf(
    id: 'canyonlands',
    name: 'Canyonlands',
    latitude: 38.2,
    longitude: -109.93,
    npsCode: 'cany',
  ),
];

final List<Park> _parks = [...sampleParks, ..._utah, ...alaskaParks, guamPark];

void main() {
  final mainMap = find.byType(ZoomableParkMap).first;
  final alaskaMap = find.byType(ZoomableParkMap).last;

  late List<String> opened;
  late ScrollController page;
  setUp(() => opened = []);

  /// Pumps the map in a page that scrolls, as on the home screen. [touchSlop]
  /// is how far a finger moves on the device before it drags.
  Future<void> pump(
    WidgetTester tester, {
    double? touchSlop,
    ThemeData? theme,
    Size screen = const Size(390, 720),
    double textScale = 1,
    TextDirection direction = TextDirection.ltr,
  }) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = screen;
    addTearDown(tester.view.reset);
    page = ScrollController();
    addTearDown(page.dispose);
    final layout = ParkMapLayout.of(
      overviewOf().copyWith(
        catalog: catalogOf(_parks),
        progress: progressOf({'lake-clark': ParkStatus.completed}),
      ),
      const UsMap(),
    );
    await tester.pumpApp(
      theme: theme,
      Builder(
        builder: (context) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            gestureSettings: DeviceGestureSettings(touchSlop: touchSlop),
            textScaler: TextScaler.linear(textScale),
          ),
          child: ContourBackdrop(
            child: Scaffold(
              body: ListView(
                controller: page,
                children: [
                  Directionality(
                    textDirection: direction,
                    child: ParkMap(
                      layout: layout,
                      onParkSelected: (park) => opened.add(park.id.value),
                    ),
                  ),
                  const SizedBox(height: 2000),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  MapCamera cameraOf(WidgetTester tester, Finder map) =>
      tester.widget<ZoomableParkMap>(map).zoom.camera.value;

  /// Where the pin of [id] is on screen.
  Offset pinOf(WidgetTester tester, Finder map, String id) {
    final widget = tester.widget<ZoomableParkMap>(map);
    final size = tester.getSize(map);
    final pin = widget.layout.placed.firstWhere((p) => p.park.id.value == id);
    return tester.getTopLeft(map) +
        cameraOf(
          tester,
          map,
        ).toView(pin.position).scale(size.width, size.height);
  }

  Future<void> doubleTap(WidgetTester tester, Offset at) async {
    await tester.tapAt(at);
    await tester.pump(kDoubleTapMinTime);
    await tester.tapAt(at);
    await tester.pumpAndSettle();
  }

  Future<void> tapPin(WidgetTester tester, Offset at) async {
    await tester.tapAt(at);
    await tester.pumpAndSettle(kDoubleTapTimeout);
  }

  /// Two fingers on [center] that move apart, up and down.
  Future<void> pinch(
    WidgetTester tester,
    Offset center, {
    double from = 30,
    double to = 60,
  }) async {
    final up = await tester.startGesture(center - Offset(0, from));
    final down = await tester.startGesture(center + Offset(0, from));
    for (var i = 1; i <= 10; i++) {
      final distance = from + (to - from) * i / 10;
      await up.moveTo(center - Offset(0, distance));
      await down.moveTo(center + Offset(0, distance));
      await tester.pump();
    }
    await up.up();
    await down.up();
    await tester.pumpAndSettle();
  }

  for (final touchSlop in [null, 8.0]) {
    group('with a touch slop of ${touchSlop ?? 'the default'}', () {
      testWidgets('one finger scrolls the page while the whole map shows', (
        tester,
      ) async {
        await pump(tester, touchSlop: touchSlop);
        await tester.timedDrag(
          mainMap,
          const Offset(0, -100),
          const Duration(milliseconds: 300),
        );
        await tester.pumpAndSettle();
        expect(page.offset, greaterThan(50));
        expect(cameraOf(tester, mainMap), MapCamera.whole);
      });

      testWidgets('one finger moves the zoomed map, not the page', (
        tester,
      ) async {
        await pump(tester, touchSlop: touchSlop);
        await doubleTap(tester, tester.getCenter(mainMap));
        final before = cameraOf(tester, mainMap);
        for (final offset in [const Offset(0, -60), const Offset(50, 0)]) {
          await tester.timedDrag(
            mainMap,
            offset,
            const Duration(milliseconds: 300),
          );
          await tester.pumpAndSettle();
        }
        final after = cameraOf(tester, mainMap);
        expect(page.offset, 0);
        expect(after.zoom, before.zoom);
        expect(after.origin.dy, greaterThan(before.origin.dy));
        expect(after.origin.dx, lessThan(before.origin.dx));
      });

      testWidgets('two fingers zoom, also when they move up and down', (
        tester,
      ) async {
        await pump(tester, touchSlop: touchSlop);
        await pinch(tester, tester.getCenter(mainMap));
        expect(cameraOf(tester, mainMap).zoom, closeTo(2, 0.1));
        expect(page.offset, 0);

        // Back out, past the whole map.
        await pinch(tester, tester.getCenter(mainMap), from: 60, to: 20);
        expect(cameraOf(tester, mainMap), MapCamera.whole);
      });
    });
  }

  testWidgets('a pinch that hardly zooms settles on the whole map', (
    tester,
  ) async {
    await pump(tester);
    await pinch(tester, tester.getCenter(mainMap), to: 31.5);
    expect(cameraOf(tester, mainMap), MapCamera.whole);
  });

  testWidgets('a trackpad scrolls the page, and pinches the map', (
    tester,
  ) async {
    await pump(tester);
    final center = tester.getCenter(mainMap);
    final scroll = await tester.createGesture(kind: PointerDeviceKind.trackpad);
    await scroll.panZoomStart(center);
    for (var i = 1; i <= 5; i++) {
      await scroll.panZoomUpdate(center, pan: Offset(0, -20.0 * i));
      await tester.pump();
    }
    await scroll.panZoomEnd();
    await tester.pumpAndSettle();
    expect(page.offset, greaterThan(50));
    expect(cameraOf(tester, mainMap), MapCamera.whole);

    page.jumpTo(0);
    await tester.pump();
    final pinch = await tester.createGesture(kind: PointerDeviceKind.trackpad);
    await pinch.panZoomStart(center);
    for (final scale in [1.2, 1.6, 2.0]) {
      await pinch.panZoomUpdate(center, scale: scale);
      await tester.pump();
    }
    await pinch.panZoomEnd();
    await tester.pumpAndSettle();
    expect(cameraOf(tester, mainMap).zoom, closeTo(2, 0.01));
  });

  testWidgets('a trackpad pinch in a browser zooms; a mouse wheel scrolls', (
    tester,
  ) async {
    await pump(tester);
    final center = tester.getCenter(mainMap);
    await tester.sendEventToBinding(
      PointerScaleEvent(position: center, scale: 3),
    );
    await tester.pump();
    expect(cameraOf(tester, mainMap).zoom, closeTo(3, 1e-9));
    await tester.sendEventToBinding(
      PointerScrollEvent(position: center, scrollDelta: const Offset(0, 40)),
    );
    await tester.pump();
    expect(page.offset, 40);
  });

  testWidgets('double taps zoom in on the spot, then show the whole map', (
    tester,
  ) async {
    await pump(tester);
    final arches = pinOf(tester, mainMap, 'arches');
    for (final zoom in [2, 4, 8]) {
      await doubleTap(tester, arches);
      expect(cameraOf(tester, mainMap).zoom, zoom);
    }
    expect(
      (pinOf(tester, mainMap, 'arches') - arches).distance,
      lessThan(0.01),
    );
    expect(opened, isEmpty);
    await doubleTap(tester, arches);
    expect(cameraOf(tester, mainMap), MapCamera.whole);
  });

  testWidgets('zooming pulls crowded parks apart, and taps hit the right one', (
    tester,
  ) async {
    await pump(tester);
    double gap() =>
        (pinOf(tester, mainMap, 'arches') -
                pinOf(tester, mainMap, 'canyonlands'))
            .distance;
    final crowded = gap();
    expect(crowded, lessThan(ParkMapPainter.pinRadius * 2));
    await doubleTap(tester, pinOf(tester, mainMap, 'arches'));
    await doubleTap(tester, pinOf(tester, mainMap, 'arches'));
    expect(gap(), closeTo(crowded * 4, 0.01));

    await tapPin(tester, pinOf(tester, mainMap, 'canyonlands'));
    await tapPin(
      tester,
      pinOf(tester, mainMap, 'arches') + const Offset(6, -6),
    );
    expect(opened, ['canyonlands', 'arches']);
  });

  testWidgets('buttons zoom the map in steps, and are off at the ends', (
    tester,
  ) async {
    await pump(tester);
    VoidCallback? press(String label) => tester
        .widgetList<AdaptiveIconButton>(find.byType(AdaptiveIconButton))
        .firstWhere((button) => button.label == label)
        .onPressed;
    expect(press('Zoom out'), isNull);

    // Presses in quick succession add up.
    await tester.tap(find.byTooltip('Zoom in'));
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(find.byTooltip('Zoom in'));
    await tester.pumpAndSettle();
    expect(cameraOf(tester, mainMap).zoom, 4);

    await tester.tap(find.byTooltip('Zoom in'));
    await tester.pumpAndSettle();
    expect(press('Zoom in'), isNull);

    for (var i = 0; i < 3; i++) {
      await tester.tap(find.byTooltip('Zoom out'));
      await tester.pumpAndSettle();
    }
    expect(cameraOf(tester, mainMap), MapCamera.whole);
    expect(press('Zoom out'), isNull);
  });

  testWidgets('moving a zoomed map rebuilds nothing', (tester) async {
    await pump(tester);
    await doubleTap(tester, tester.getCenter(mainMap));
    Widget paint() => tester.widget(
      find.descendant(of: mainMap, matching: find.byType(CustomPaint)),
    );
    final before = paint();
    final camera = cameraOf(tester, mainMap);
    await tester.drag(mainMap, const Offset(40, 0));
    await tester.pump();
    expect(cameraOf(tester, mainMap), isNot(camera));
    expect(paint(), same(before));
    await tester.pumpAndSettle(kDoubleTapTimeout);
  });

  testWidgets('keeps its zoom when it scrolls away', (tester) async {
    await pump(tester);
    await doubleTap(tester, tester.getCenter(mainMap));
    page.jumpTo(1800);
    await tester.pumpAndSettle();
    page.jumpTo(0);
    await tester.pumpAndSettle();
    expect(cameraOf(tester, mainMap).zoom, 2);
  });

  testWidgets('an inset zooms in on its parks and back out', (tester) async {
    await pump(tester, screen: const Size(390, 1400));
    await tester.tap(find.byTooltip('Zoom in on Alaska'));
    await tester.pumpAndSettle();
    expect(cameraOf(tester, alaskaMap).isZoomed, isTrue);
    expect(cameraOf(tester, mainMap), MapCamera.whole);
    await tapPin(tester, pinOf(tester, alaskaMap, 'kenai-fjords'));
    expect(opened, ['kenai-fjords']);

    await tester.tap(find.byTooltip('Show all of Alaska'));
    await tester.pumpAndSettle();
    expect(cameraOf(tester, alaskaMap), MapCamera.whole);
  });

  testWidgets('the cards never ask a button for its size', (tester) async {
    await pump(tester);

    // A native button cannot answer: on a device the home screen would fail
    // to lay out. Tests draw a stand-in that can, hence this check.
    final button = find.descendant(
      of: find.byType(IntrinsicHeight),
      matching: find.byType(AdaptiveIconButton),
    );
    final box = tester.renderObject<RenderBox>(button);
    expect(box.constraints.isTight, isTrue);
  });

  testWidgets('an inset with one park is a button; the rest are chips', (
    tester,
  ) async {
    await pump(tester, screen: const Size(390, 1400));
    await tester.tap(find.text('American Samoa'));
    await tester.tap(find.text('War in the Pacific'));
    await tester.pumpAndSettle();
    expect(opened, ['american-samoa', 'war-in-the-pacific']);
    expect(find.text('Not on the map'), findsOneWidget);
  });

  testWidgets('screen readers hear the counts and can open the parks', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pump(tester, screen: const Size(390, 1400));
    expect(
      find.bySemanticsLabel(
        'Map of parks. To open a park, use the status buttons above the map.',
      ),
      findsOneWidget,
    );
    final samoa = tester.getSemantics(
      find.bySemanticsLabel('American Samoa: 0 of 1 park visited, 0%'),
    );
    expect(
      samoa,
      isSemantics(isButton: true, hasTapAction: true, hint: 'Opens the park'),
    );
    final alaska = tester.getSemantics(
      find.bySemanticsLabel('Alaska: 1 of 2 parks visited, 50%'),
    );
    final actions = {
      for (final id
          in alaska.getSemanticsData().customSemanticsActionIds ?? <int>[])
        CustomSemanticsAction.getAction(id)?.label: id,
    };
    expect(
      actions.keys,
      unorderedEquals(['Open Lake Clark', 'Open Kenai Fjords']),
    );
    tester.binding.performSemanticsAction(
      SemanticsActionEvent(
        type: SemanticsAction.customAction,
        viewId: tester.view.viewId,
        nodeId: alaska.id,
        arguments: actions['Open Lake Clark'],
      ),
    );
    expect(opened, ['lake-clark']);
    semantics.dispose();
  });

  testWidgets('the cards go side by side when there is room', (tester) async {
    // Names may take two lines, so not to the pixel.
    final sideBySide = closeTo(0, 24);
    double top(String name) => tester.getTopLeft(find.text(name)).dy;
    double below() => top('American Samoa') - top('Alaska');
    await pump(tester, screen: const Size(390, 1400));
    expect(below(), sideBySide);
    await pump(tester, screen: const Size(800, 1400));
    expect(below(), sideBySide);
    // Too narrow for two.
    await pump(tester, screen: const Size(270, 1400));
    expect(below(), greaterThan(100));
  });

  for (final direction in TextDirection.values) {
    testWidgets('fits at twice the text size (${direction.name})', (
      tester,
    ) async {
      for (final width in [320.0, 390.0, 800.0]) {
        await pump(
          tester,
          screen: Size(width, 2400),
          textScale: 2,
          direction: direction,
        );
        expect(tester.takeException(), isNull, reason: 'at $width');
      }
    });
  }

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await pump(tester, theme: theme, screen: const Size(390, 1400));
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }
}
