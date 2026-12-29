import 'dart:ui' show DisplayFeature, DisplayFeatureState, DisplayFeatureType;

import 'package:app_responsive/app_responsive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';

NavDestination dest(String label, [IconData icon = Icons.home]) =>
    NavDestination.create(
      label: label,
      icon: icon,
    ).getOrElse((f) => fail('$f'));

NavDestinations dests([List<String> labels = const ['Home', 'Search', 'Me']]) =>
    NavDestinations.create([for (final l in labels) dest(l)])
        .getOrElse((f) => fail('$f'));

Future<void> pumpAt(
  WidgetTester tester,
  Size size,
  Widget child, {
  List<DisplayFeature> features = const [],
}) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      builder: (context, app) => MediaQuery(
        data: MediaQuery.of(context).copyWith(displayFeatures: features),
        child: app!,
      ),
      home: Scaffold(body: child),
    ),
  );
}

void main() {
  group('window classes', () {
    test('width classes follow the Material 3 breakpoints', () {
      expect(WindowWidthClass.of(0), WindowWidthClass.compact);
      expect(WindowWidthClass.of(599.9), WindowWidthClass.compact);
      expect(WindowWidthClass.of(600), WindowWidthClass.medium);
      expect(WindowWidthClass.of(839.9), WindowWidthClass.medium);
      expect(WindowWidthClass.of(840), WindowWidthClass.expanded);
      expect(WindowWidthClass.of(1199.9), WindowWidthClass.expanded);
      expect(WindowWidthClass.of(1200), WindowWidthClass.large);
      expect(WindowWidthClass.of(1599.9), WindowWidthClass.large);
      expect(WindowWidthClass.of(1600), WindowWidthClass.extraLarge);
    });

    test('height classes follow the Material 3 breakpoints', () {
      expect(WindowHeightClass.of(479.9), WindowHeightClass.compact);
      expect(WindowHeightClass.of(480), WindowHeightClass.medium);
      expect(WindowHeightClass.of(899.9), WindowHeightClass.medium);
      expect(WindowHeightClass.of(900), WindowHeightClass.expanded);
    });

    test('nonsense sizes are compact, never an error', () {
      for (final bad in [double.nan, -5.0, double.negativeInfinity]) {
        expect(WindowWidthClass.of(bad), WindowWidthClass.compact);
        expect(WindowHeightClass.of(bad), WindowHeightClass.compact);
      }
    });

    test('a class has both parts and compares by value', () {
      expect(
        WindowClass.ofSize(const Size(700, 500)),
        const WindowClass(
          width: WindowWidthClass.medium,
          height: WindowHeightClass.medium,
        ),
      );
    });

    testWidgets('ResponsiveBuilder classifies the space it is given', (
      tester,
    ) async {
      WindowClass? seen;
      await pumpAt(
        tester,
        const Size(1000, 400),
        ResponsiveBuilder(
          builder: (context, c) {
            seen = c;
            return const SizedBox();
          },
        ),
      );
      expect(seen?.width, WindowWidthClass.expanded);
      expect(seen?.height, WindowHeightClass.compact);
    });

    testWidgets('a narrow pane inside a wide window is compact', (
      tester,
    ) async {
      WindowClass? seen;
      await pumpAt(
        tester,
        const Size(1400, 900),
        Align(
          alignment: Alignment.centerLeft,
          child: SizedBox(
            width: 400,
            child: ResponsiveBuilder(
              builder: (context, c) {
                seen = c;
                return const SizedBox();
              },
            ),
          ),
        ),
      );
      expect(seen?.width, WindowWidthClass.compact);
    });

    testWidgets('unbounded space falls back to the screen size', (
      tester,
    ) async {
      WindowClass? seen;
      await pumpAt(
        tester,
        const Size(900, 700),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ResponsiveBuilder(
            builder: (context, c) {
              seen = c;
              return const SizedBox(width: 10, height: 10);
            },
          ),
        ),
      );
      expect(seen?.width, WindowWidthClass.expanded);
    });
  });

  testWidgets('unbounded height falls back to the screen height', (
    tester,
  ) async {
    WindowClass? seen;
    await pumpAt(
      tester,
      const Size(500, 950),
      SingleChildScrollView(
        child: ResponsiveBuilder(
          builder: (context, c) {
            seen = c;
            return const SizedBox(height: 10);
          },
        ),
      ),
    );
    expect(seen?.height, WindowHeightClass.expanded);
    expect(seen?.width, WindowWidthClass.compact);
  });

  group('ResponsiveLayout', () {
    Widget layout({
      bool medium = false,
      bool expanded = false,
      bool large = false,
      bool extraLarge = false,
    }) => ResponsiveLayout(
      compact: (_) => const Text('compact'),
      medium: medium ? (_) => const Text('medium') : null,
      expanded: expanded ? (_) => const Text('expanded') : null,
      large: large ? (_) => const Text('large') : null,
      extraLarge: extraLarge ? (_) => const Text('extraLarge') : null,
    );

    testWidgets('each class uses its own layout when given', (tester) async {
      for (final (width, name) in [
        (400.0, 'compact'),
        (700.0, 'medium'),
        (900.0, 'expanded'),
        (1300.0, 'large'),
        (1700.0, 'extraLarge'),
      ]) {
        await pumpAt(
          tester,
          Size(width, 800),
          layout(medium: true, expanded: true, large: true, extraLarge: true),
        );
        expect(find.text(name), findsOneWidget, reason: name);
      }
    });

    testWidgets('a missing layout falls back to the nearest smaller one', (
      tester,
    ) async {
      for (final (width, name) in [
        (400.0, 'compact'),
        (700.0, 'compact'),
        (900.0, 'expanded'),
        (1300.0, 'expanded'),
        (1700.0, 'expanded'),
      ]) {
        await pumpAt(tester, Size(width, 800), layout(expanded: true));
        expect(find.text(name), findsOneWidget, reason: '$width');
      }
    });

    testWidgets('with only compact, every size shows it', (tester) async {
      for (final width in [400.0, 700.0, 900.0, 1300.0, 1700.0]) {
        await pumpAt(tester, Size(width, 800), layout());
        expect(find.text('compact'), findsOneWidget, reason: '$width');
      }
    });
  });

  group('ConstrainedContent', () {
    testWidgets('limits and centres wide content', (tester) async {
      await pumpAt(
        tester,
        const Size(1400, 800),
        const ConstrainedContent(child: SizedBox.expand(key: Key('content'))),
      );
      final rect = tester.getRect(find.byKey(const Key('content')));
      expect(rect.width, ConstrainedContent.defaultMaxWidth);
      expect(rect.center.dx, 700);
    });

    testWidgets('does not change narrow content', (tester) async {
      await pumpAt(
        tester,
        const Size(400, 800),
        const ConstrainedContent(child: SizedBox.expand(key: Key('content'))),
      );
      expect(tester.getRect(find.byKey(const Key('content'))).width, 400);
    });

    testWidgets('a custom width is respected', (tester) async {
      await pumpAt(
        tester,
        const Size(1400, 800),
        const ConstrainedContent(
          maxWidth: 500,
          child: SizedBox.expand(key: Key('content')),
        ),
      );
      expect(tester.getRect(find.byKey(const Key('content'))).width, 500);
    });

    test('the width cannot be tiny or unbounded', () {
      expect(
        () => ConstrainedContent(maxWidth: 100, child: const SizedBox()),
        throwsAssertionError,
      );
      expect(
        () => ConstrainedContent(
          maxWidth: double.infinity,
          child: const SizedBox(),
        ),
        throwsAssertionError,
      );
    });
  });

  group('AdaptiveTwoPane', () {
    Widget pane() => const AdaptiveTwoPane(
      first: Text('first'),
      second: Text('second'),
      single: Text('single'),
    );

    testWidgets('narrow windows show only the single pane', (tester) async {
      await pumpAt(tester, const Size(500, 800), pane());
      expect(find.text('single'), findsOneWidget);
      expect(find.text('first'), findsNothing);
      expect(find.text('second'), findsNothing);
    });

    testWidgets('wide windows show both panes, split by the fraction', (
      tester,
    ) async {
      await pumpAt(tester, const Size(1000, 800), pane());
      expect(find.text('single'), findsNothing);
      expect(find.text('first'), findsOneWidget);
      expect(find.text('second'), findsOneWidget);
      expect(
        tester
            .getRect(
              find
                  .ancestor(
                    of: find.text('first'),
                    matching: find.byType(SizedBox),
                  )
                  .first,
            )
            .width,
        400,
      );
    });

    testWidgets('a vertical hinge splits the panes around it', (tester) async {
      await pumpAt(
        tester,
        const Size(1000, 800),
        pane(),
        features: const [
          DisplayFeature(
            bounds: Rect.fromLTWH(480, 0, 40, 800),
            type: DisplayFeatureType.hinge,
            state: DisplayFeatureState.unknown,
          ),
        ],
      );
      final first = tester.getTopLeft(find.text('first'));
      final second = tester.getTopLeft(find.text('second'));
      expect(first.dx, lessThan(480));
      expect(second.dx, 520);
    });

    testWidgets('a half-opened fold also splits the panes', (tester) async {
      await pumpAt(
        tester,
        const Size(1000, 800),
        pane(),
        features: const [
          DisplayFeature(
            bounds: Rect.fromLTWH(495, 0, 10, 800),
            type: DisplayFeatureType.fold,
            state: DisplayFeatureState.postureHalfOpened,
          ),
        ],
      );
      expect(tester.getTopLeft(find.text('second')).dx, 505);
    });

    testWidgets('a flat fold, a cutout or a horizontal hinge do not split', (
      tester,
    ) async {
      for (final feature in const [
        DisplayFeature(
          bounds: Rect.fromLTWH(495, 0, 10, 800),
          type: DisplayFeatureType.fold,
          state: DisplayFeatureState.postureFlat,
        ),
        DisplayFeature(
          bounds: Rect.fromLTWH(400, 0, 100, 30),
          type: DisplayFeatureType.cutout,
          state: DisplayFeatureState.unknown,
        ),
        DisplayFeature(
          bounds: Rect.fromLTWH(0, 395, 1000, 10),
          type: DisplayFeatureType.hinge,
          state: DisplayFeatureState.unknown,
        ),
      ]) {
        await pumpAt(
          tester,
          const Size(1000, 800),
          pane(),
          features: [feature],
        );
        // The ordinary width rule: 40% for the first pane.
        expect(tester.getTopLeft(find.text('second')).dx, 400);
      }
    });

    testWidgets('a hinge that leaves a side too narrow is ignored', (
      tester,
    ) async {
      await pumpAt(
        tester,
        const Size(1000, 800),
        pane(),
        features: const [
          DisplayFeature(
            bounds: Rect.fromLTWH(100, 0, 20, 800),
            type: DisplayFeatureType.hinge,
            state: DisplayFeatureState.unknown,
          ),
        ],
      );
      expect(tester.getTopLeft(find.text('second')).dx, 400);
    });

    testWidgets('a hinge on a narrow window still shows the single pane', (
      tester,
    ) async {
      await pumpAt(
        tester,
        const Size(500, 800),
        pane(),
        features: const [
          DisplayFeature(
            bounds: Rect.fromLTWH(240, 0, 20, 800),
            type: DisplayFeatureType.hinge,
            state: DisplayFeatureState.unknown,
          ),
        ],
      );
      expect(find.text('single'), findsOneWidget);
    });

    test('the split must leave room for both panes', () {
      for (final bad in [0.05, 0.1, 0.9, 0.95]) {
        expect(
          () => AdaptiveTwoPane(
            first: const SizedBox(),
            second: const SizedBox(),
            single: const SizedBox(),
            splitFraction: bad,
          ),
          throwsAssertionError,
          reason: '$bad',
        );
      }
    });
  });

  group('NavDestination and NavDestinations', () {
    test('a label is trimmed, non-blank, at most 30 characters', () {
      expect(dest('  Home ').label, 'Home');
      expect(
        NavDestination.create(label: ' ', icon: Icons.home).isLeft(),
        isTrue,
      );
      expect(
        NavDestination.create(label: 'a' * 31, icon: Icons.home).isLeft(),
        isTrue,
      );
      expect(
        NavDestination.create(label: 'a' * 30, icon: Icons.home).isRight(),
        isTrue,
      );
    });

    test('the selected icon defaults to the icon', () {
      expect(dest('A').selectedIcon, Icons.home);
      expect(
        NavDestination.create(
          label: 'A',
          icon: Icons.home_outlined,
          selectedIcon: Icons.home,
        ).getOrElse((f) => fail('$f')).selectedIcon,
        Icons.home,
      );
    });

    test('2 to 6 destinations with distinct labels', () {
      Either<dynamic, NavDestinations> make(List<String> labels) =>
          NavDestinations.create([for (final l in labels) dest(l)]);
      expect(make(['A']).isLeft(), isTrue);
      expect(make(['A', 'B']).isRight(), isTrue);
      expect(make(['A', 'B', 'C', 'D', 'E', 'F']).isRight(), isTrue);
      expect(make(['A', 'B', 'C', 'D', 'E', 'F', 'G']).isLeft(), isTrue);
      expect(make(['A', 'A']).isLeft(), isTrue);
      expect(dests().length, 3);
    });

    test('the destinations are unmodifiable', () {
      expect(() => dests().items.add(dest('X')), throwsUnsupportedError);
    });
  });

  group('AdaptiveNavigation', () {
    Widget nav({int selected = 0, ValueChanged<int>? onSelected}) =>
        AdaptiveNavigation(
          destinations: dests(),
          selectedIndex: selected,
          onSelected: onSelected ?? (_) {},
          body: const Text('body'),
        );

    testWidgets('narrow windows get a bottom bar', (tester) async {
      await pumpAt(tester, const Size(400, 800), nav());
      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.byType(NavigationRail), findsNothing);
      expect(find.text('body'), findsOneWidget);
      expect(find.text('Search'), findsOneWidget);
    });

    testWidgets('medium windows get a rail with labels under the icons', (
      tester,
    ) async {
      await pumpAt(tester, const Size(700, 800), nav());
      final rail = tester.widget<NavigationRail>(find.byType(NavigationRail));
      expect(rail.extended, isFalse);
      expect(rail.labelType, NavigationRailLabelType.all);
      expect(find.byType(NavigationBar), findsNothing);
    });

    testWidgets('wide windows get an extended rail', (tester) async {
      for (final width in [900.0, 1300.0, 1800.0]) {
        await pumpAt(tester, Size(width, 800), nav());
        final rail = tester.widget<NavigationRail>(find.byType(NavigationRail));
        expect(rail.extended, isTrue, reason: '$width');
        expect(find.text('Home'), findsOneWidget, reason: '$width');
      }
    });

    testWidgets('picking a destination reports its index', (tester) async {
      final picked = <int>[];
      for (final width in [400.0, 700.0, 900.0]) {
        await pumpAt(tester, Size(width, 800), nav(onSelected: picked.add));
        await tester.tap(find.text('Search'));
      }
      expect(picked, [1, 1, 1]);
    });

    testWidgets('a stale index is clamped into range', (tester) async {
      await pumpAt(tester, const Size(400, 800), nav(selected: 9));
      expect(
        tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
        2,
      );
      await pumpAt(tester, const Size(400, 800), nav(selected: -3));
      expect(
        tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
        0,
      );
    });
  });
}
