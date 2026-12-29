import 'package:app_sheets/app_sheets.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

/// A page on a sheet, with a name to find it by.
class _Page extends StatelessWidget {
  const new(this.name);

  final String name;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      SheetTitleBar(
        title: name,
        closeButton: IconButton(
          tooltip: 'Close $name',
          onPressed: () => Navigator.pop(context, 'answer of $name'),
          icon: const Icon(Icons.close),
        ),
      ),
      Expanded(
        child: ListView(
          children: [
            TextButton(onPressed: () {}, child: Text('button of $name')),
            KeepsDrags(
              child: SizedBox(
                height: 100,
                child: ListWheelScrollView(
                  itemExtent: 30,
                  children: [
                    for (var i = 0; i < 20; i++) Text('$name wheel $i'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

void main() {
  const screen = 844.0;
  const wide = Size(1280, 800);
  final navigator = GlobalKey<NavigatorState>();
  var tapsBehind = 0;

  /// An app with the resizable sheet "lists" over what is behind it.
  Future<void> open(
    WidgetTester tester, {
    Size size = const Size(390, screen),
    bool reduceMotion = false,
  }) async {
    tapsBehind = 0;
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: navigator,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(disableAnimations: reduceMotion),
          child: Stack(
            children: [
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => tapsBehind++,
                ),
              ),
              SheetHeights(child: child ?? const SizedBox.shrink()),
            ],
          ),
        ),
        onGenerateInitialRoutes: (_) => [
          SheetRoute<void>(
            SheetPage(kind: resizable, child: const _Page('lists')),
          ),
        ],
        onGenerateRoute: (_) => null,
      ),
    );
    await tester.pumpAndSettle();
  }

  /// Opens a sheet, as a router does.
  void start(String name, SheetKind kind) => navigator.currentState
      ?.push(SheetRoute<void>(SheetPage(kind: kind, child: _Page(name))))
      .ignore();

  Future<void> push(WidgetTester tester, String name, [SheetKind? kind]) async {
    start(name, kind ?? resizable);
    await tester.pumpAndSettle();
  }

  Finder page(String name) => find.byWidgetPredicate(
    (widget) => widget is _Page && widget.name == name,
  );

  double topOf(WidgetTester tester, String name) =>
      tester.getTopLeft(page(name)).dy;

  Future<void> drag(WidgetTester tester, String name, double dy) async {
    await tester.dragFrom(Offset(195, topOf(tester, name) + 8), Offset(0, dy));
    await tester.pumpAndSettle();
  }

  Future<void> close(WidgetTester tester, String name) async {
    await tester.tap(find.byTooltip('Close $name'));
    await tester.pumpAndSettle();
  }

  testWidgets('a sheet comes up over the other, which stays as it was', (
    tester,
  ) async {
    await open(tester);
    await push(tester, 'detail');
    expect(topOf(tester, 'lists'), greaterThanOrEqualTo(screen));
    await close(tester, 'detail');
    expect(page('detail'), findsNothing);
    expect(topOf(tester, 'lists'), closeTo(screen / 2, 1));
  });

  testWidgets('a sheet opens as high as the one below, but not low', (
    tester,
  ) async {
    await open(tester);
    await drag(tester, 'lists', 300);
    expect(topOf(tester, 'lists'), greaterThan(screen * 0.7));
    expect(
      SheetHeights.maybeOf(tester.element(page('lists')))?.value,
      SheetHeight.peek,
    );
    await push(tester, 'detail');
    expect(topOf(tester, 'detail'), closeTo(screen / 2, 1));
    await close(tester, 'detail');
    expect(topOf(tester, 'lists'), greaterThan(screen * 0.7));

    await drag(tester, 'lists', -700);
    await push(tester, 'detail');
    expect(topOf(tester, 'detail'), lessThan(screen * 0.2));
  });

  testWidgets('a sheet that comes back is no higher than what covered it', (
    tester,
  ) async {
    await open(tester);
    await push(tester, 'detail');
    await drag(tester, 'detail', 300);
    await close(tester, 'detail');
    expect(topOf(tester, 'lists'), greaterThan(screen * 0.7));
  });

  testWidgets('only its button closes a page', (tester) async {
    await open(tester);
    await push(tester, 'search', const SheetKind.page());
    final top = topOf(tester, 'search');
    expect(top, lessThan(screen * 0.2));
    await drag(tester, 'search', 600);
    await tester.tapAt(const Offset(195, 60));
    await tester.pumpAndSettle();
    expect(topOf(tester, 'search'), closeTo(top, 1));
    expect(tapsBehind, 0);
    await close(tester, 'search');
    expect(page('search'), findsNothing);
  });

  testWidgets('a resizable sheet over a page uncovers what is behind', (
    tester,
  ) async {
    await open(tester);
    await push(tester, 'search', const SheetKind.page());
    await push(tester, 'detail');
    expect(topOf(tester, 'search'), greaterThanOrEqualTo(screen));
    expect(topOf(tester, 'lists'), greaterThanOrEqualTo(screen));
    await tester.tapAt(const Offset(195, 100));
    expect(tapsBehind, 1);

    await drag(tester, 'detail', 300);
    await close(tester, 'detail');
    expect(topOf(tester, 'search'), lessThan(screen * 0.2));
    await close(tester, 'search');
    // As low as the detail was.
    expect(topOf(tester, 'lists'), greaterThan(screen * 0.7));
    expect(topOf(tester, 'lists'), lessThan(screen));
  });

  testWidgets('the keyboard and screen readers only reach the top sheet', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await open(tester);
    await push(tester, 'detail');
    expect(find.semantics.byLabel('Size of the panel'), findsOne);
    expect(find.semantics.byLabel('button of lists'), findsNothing);
    expect(find.semantics.byLabel('button of detail'), findsOne);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(page('detail'), findsNothing);
    semantics.dispose();
  });

  for (final (name, kind, give) in [
    ('page', const SheetKind.page(), 0.01),
    // It swells a little under every finger, and goes back.
    ('resizable sheet', resizable, 6.0),
  ]) {
    testWidgets('a control that turns by itself does not move a $name', (
      tester,
    ) async {
      await open(tester);
      await push(tester, 'form', kind);
      final top = topOf(tester, 'form');
      for (final dy in [120.0, -120.0]) {
        final finger = await tester.startGesture(
          tester.getCenter(
            find.descendant(
              of: page('form'),
              matching: find.byType(ListWheelScrollView),
            ),
          ),
        );
        for (var i = 0; i < 12; i++) {
          await finger.moveBy(Offset(0, dy / 12));
          await tester.pump(const Duration(milliseconds: 16));
          expect(topOf(tester, 'form'), closeTo(top, give));
        }
        await finger.up();
        await tester.pumpAndSettle();
        expect(topOf(tester, 'form'), closeTo(top, 0.01));
      }
    });
  }

  testWidgets('sheets stand at the side of wide windows, on each other', (
    tester,
  ) async {
    for (final size in [wide, const Size(1700, 900), const Size(700, 390)]) {
      await open(tester, size: size);
      await push(tester, 'detail');
      await push(tester, 'search', const SheetKind.page());
      expect(
        tester.getSize(page('search')).width,
        lessThan(AppSheet.asideWidth),
      );
      expect(tester.getSize(page('search')).height, greaterThan(300));
      // What is beside them stays in use.
      await tester.tapAt(Offset(size.width - 20, 200));
      expect(tapsBehind, 1);
      await close(tester, 'search');
      expect(page('detail'), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('a tablet held upright has them at the bottom', (tester) async {
    await open(tester, size: const Size(800, 1200));
    expect(topOf(tester, 'lists'), closeTo(600, 1));
  });

  testWidgets('nothing slides when motion is reduced', (tester) async {
    await open(tester, reduceMotion: true);
    start('detail', resizable);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(topOf(tester, 'detail'), closeTo(screen / 2, 1));
    await tester.pumpAndSettle();
  });

  testWidgets('showSheet gives the answer of its page', (tester) async {
    await open(tester);
    String? answer;
    showSheet<String>(
      tester.element(page('lists')),
      child: const _Page('question'),
    ).then((value) => answer = value).ignore();
    await tester.pumpAndSettle();
    await close(tester, 'question');
    expect(answer, 'answer of question');
  });

  testWidgets('SheetPage works in the pages of a Navigator', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Navigator(
          pages: [
            const MaterialPage<void>(child: Text('home')),
            SheetPage<void>(kind: resizable, child: const _Page('sheet')),
          ],
          onDidRemovePage: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('home'), findsOneWidget);
    expect(page('sheet'), findsOneWidget);
    final route = ModalRoute.of(tester.element(page('sheet')));
    // It dims what it covers by itself.
    expect(route?.barrierColor, isNull);
    expect(route?.barrierLabel, isNull);
  });

  for (final brightness in Brightness.values) {
    testWidgets('is accessible, ${brightness.name}', (tester) async {
      final semantics = tester.ensureSemantics();
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(brightness: brightness),
          home: AppSheet(kind: resizable, child: const _Page('sheet')),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        tester.getSemantics(find.text('sheet')),
        isSemantics(isHeader: true),
      );
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }
}
