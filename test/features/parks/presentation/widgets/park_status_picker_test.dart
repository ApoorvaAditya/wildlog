import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_stamp_painter.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_status_picker.dart';
import 'package:wildlog/features/parks/presentation/widgets/status_mark.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../../helpers/pump_app.dart';

const _places = ['Completed', 'Mostly complete', 'Need to go back'];

Finder _stamp() => find.byWidgetPredicate(
  (w) => w is CustomPaint && w.painter is PerforatedPaperPainter,
);

StampRingPainter _ring(WidgetTester tester) => tester
    .widgetList<CustomPaint>(find.byType(CustomPaint))
    .map((paint) => paint.painter)
    .whereType<StampRingPainter>()
    .last;

void main() {
  Future<List<ParkStatus>> pump(
    WidgetTester tester, {
    ParkStatus status = ParkStatus.notVisited,
    bool hasVisits = false,
    double scale = 1,
    bool isStill = false,
    ThemeData? theme,
  }) async {
    tester.view
      ..physicalSize = const Size(360, 800)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final chosen = <ParkStatus>[];
    var current = status;
    await tester.pumpApp(
      theme: theme,
      Builder(
        builder: (context) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(scale),
            disableAnimations: isStill,
          ),
          child: Material(
            color: Theme.of(context).colorScheme.surface,
            child: SingleChildScrollView(
              child: StatefulBuilder(
                builder: (context, setState) => ParkStatusPicker(
                  status: current,
                  hasVisits: hasVisits,
                  onChanged: (value) => setState(() {
                    chosen.add(value);
                    current = value;
                  }),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    return chosen;
  }

  Rect placeOf(WidgetTester tester, String label) => tester.getRect(
    find.ancestor(of: find.text(label), matching: find.byType(InkWell)),
  );

  testWidgets('three even places fill the width', (tester) async {
    await pump(tester);
    final places = [for (final label in _places) placeOf(tester, label)];
    expect(places.map((r) => r.top).toSet(), hasLength(1));
    expect(places.map((r) => r.height).toSet(), hasLength(1));
    expect(
      places.first.height,
      greaterThanOrEqualTo(ParkStatusPicker.placeHeight),
    );
    expect(places.first.left, 0);
    expect(places.last.right, moreOrLessEquals(360));
    expect(places[1].width, moreOrLessEquals(places[0].width));
    expect(_stamp(), findsNothing);
  });

  testWidgets('at large text the places are one column', (tester) async {
    await pump(tester, scale: 2, status: ParkStatus.completed);
    final places = [for (final label in _places) placeOf(tester, label)];
    expect(places.map((r) => r.width).toSet(), {360});
    expect(places[1].top, greaterThan(places[0].bottom));
    // Straight, so that it covers none of its neighbours, with the mark
    // beside the name.
    final tilt = tester.widget<Transform>(
      find.ancestor(of: _stamp(), matching: find.byType(Transform)).first,
    );
    expect(tilt.transform.entry(1, 0), 0);
    final mark = find.descendant(
      of: _stamp(),
      matching: find.byWidgetPredicate(
        (w) => w is CustomPaint && w.painter is StatusMarkPainter,
      ),
    );
    expect(
      tester.getCenter(mark).dy,
      moreOrLessEquals(tester.getCenter(find.text('Completed')).dy, epsilon: 1),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('the stamp lands in the place pressed', (tester) async {
    final knocks = <Object?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'HapticFeedback.vibrate') knocks.add(call.arguments);
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    final chosen = await pump(tester, status: ParkStatus.completed);
    expect(_stamp(), findsOneWidget);
    final gesture = await tester.press(find.text('Need to go back'));
    await tester.pump(const Duration(milliseconds: 200));
    expect(
      tester
          .widget<AnimatedScale>(
            find.ancestor(
              of: find.text('Need to go back'),
              matching: find.byType(AnimatedScale),
            ),
          )
          .scale,
      lessThan(1),
    );
    await gesture.up();
    await tester.pump();
    expect(chosen, [ParkStatus.needToGoBack]);
    final place = placeOf(tester, 'Mostly complete').size;
    Rect paper() => tester.getRect(_stamp().last);

    // On its way down it is larger than its place, and the old one is going.
    await tester.pump(const Duration(milliseconds: 50));
    expect(_stamp(), findsNWidgets(2));
    expect(paper().width, greaterThan(place.width * 1.2));
    expect(knocks, isEmpty);

    // It hits the page: a knock, and a ring around it.
    await tester.pump(const Duration(milliseconds: 160));
    await tester.pump(const Duration(milliseconds: 60));
    expect(knocks, ['HapticFeedbackType.mediumImpact']);
    expect(_stamp(), findsOneWidget);
    expect(_ring(tester).progress, inExclusiveRange(0, 1));

    await tester.pumpAndSettle();
    expect(_stamp(), findsOneWidget);
    expect(_ring(tester).progress, 1);
    expect(paper().width, lessThan(place.width * 1.1));
  });

  testWidgets('a stamp that is there from the start does not land', (
    tester,
  ) async {
    await pump(tester, status: ParkStatus.completed);
    expect(tester.hasRunningAnimations, isFalse);
    expect(_ring(tester).progress, 1);
  });

  testWidgets('with reduced motion it is there at once', (tester) async {
    await pump(tester, isStill: true);
    for (final label in ['Completed', 'Mostly complete']) {
      await tester.tap(find.text(label));
      await tester.pump();
      await tester.pump();
      expect(_stamp(), findsOneWidget);
      expect(_ring(tester).progress, 1);
    }
  });

  testWidgets('is radio buttons; a visit takes the last away', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester, status: ParkStatus.mostlyComplete);
    for (final label in _places) {
      expect(
        tester.getSemantics(find.text(label)),
        isSemantics(
          label: label,
          isInMutuallyExclusiveGroup: true,
          isChecked: label == 'Mostly complete',
          hasTapAction: true,
        ),
      );
    }
    expect(
      tester.getSemantics(find.text('Not visited')),
      isSemantics(
        isInMutuallyExclusiveGroup: true,
        isChecked: false,
        hasTapAction: true,
      ),
    );
    await pump(tester, status: ParkStatus.mostlyComplete, hasVisits: true);
    expect(find.text('Not visited'), findsNothing);
    expect(find.text('Mostly complete'), findsOneWidget);
    semantics.dispose();
  });

  for (final (name, theme) in [
    ('dark', AppTheme.dark()),
    ('light iOS', AppTheme.light().copyWith(platform: TargetPlatform.iOS)),
  ]) {
    testWidgets('keeps contrast and targets ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await pump(tester, status: ParkStatus.needToGoBack, theme: theme);
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      // Not visited, chosen, and focus from a keyboard.
      await tester.tap(find.text('Not visited'));
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
      expect(_stamp(), findsNothing);
      semantics.dispose();
    });
  }

  test('the painters repaint only when they look different', () {
    final scheme = AppTheme.light().colorScheme;
    final paper = PerforatedPaperPainter(color: scheme.surface);
    expect(
      paper.shouldRepaint(PerforatedPaperPainter(color: scheme.surface)),
      isFalse,
    );
    expect(
      paper.shouldRepaint(PerforatedPaperPainter(color: scheme.primary)),
      isTrue,
    );
    final dashes = DashedPlacePainter(color: scheme.primary, radius: 16);
    expect(
      dashes.shouldRepaint(
        DashedPlacePainter(color: scheme.primary, radius: 16),
      ),
      isFalse,
    );
    expect(
      dashes.shouldRepaint(
        DashedPlacePainter(color: scheme.primary, radius: 8),
      ),
      isTrue,
    );
  });

  test('the ring repaints only when it looks different', () {
    final scheme = AppTheme.light().colorScheme;
    StampRingPainter ring({Color? color, double radius = 16, double at = 0}) =>
        StampRingPainter(
          color: color ?? scheme.primary,
          radius: radius,
          progress: at,
        );
    expect(ring().shouldRepaint(ring()), isFalse);
    expect(ring().shouldRepaint(ring(at: 0.5)), isTrue);
    expect(ring().shouldRepaint(ring(radius: 8)), isTrue);
    expect(ring().shouldRepaint(ring(color: scheme.surface)), isTrue);
  });

  test('the holes are bitten out of the edges', () {
    const size = Size(100, 80);
    final outline = PerforatedPaperPainter.outline(size);
    expect(outline.contains(const Offset(50, 40)), isTrue);
    expect(outline.contains(const Offset(5, 1)), isFalse);
    expect(outline.contains(const Offset(1, 5)), isFalse);
    // An empty canvas has no holes to place.
    expect(
      PerforatedPaperPainter.outline(Size.zero).getBounds().longestSide,
      lessThanOrEqualTo(PerforatedPaperPainter.hole * 2),
    );
  });
}
