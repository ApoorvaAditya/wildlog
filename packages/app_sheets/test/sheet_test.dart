import 'package:app_sheets/app_sheets.dart';
import 'package:app_sheets/src/sheet_height.dart' show SharedHeight;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

void main() {
  Future<void> pumpSheet(
    WidgetTester tester, {
    bool reduceMotion = false,
  }) async {
    await tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(
          size: const Size(800, 600),
          disableAnimations: reduceMotion,
        ),
        child: SheetHeights(
          child: MaterialApp(
            home: AppSheet(
              kind: resizable,
              child: Builder(
                builder: (context) => ListView(
                  children: [
                    const Text('panel'),
                    const TextField(),
                    for (final height in SheetHeight.values)
                      TextButton(
                        onPressed: () =>
                            SheetHeightRequest(height).dispatch(context),
                        child: Text(height.name),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  double top(WidgetTester tester) => tester.getTopLeft(find.text('panel')).dy;

  testWidgets('the sheet moves to the height that its content asks for', (
    tester,
  ) async {
    await pumpSheet(tester);
    final half = top(tester);

    await tester.tap(find.text('full'));
    await tester.pumpAndSettle();
    final full = top(tester);
    expect(full, lessThan(half));

    await tester.tap(find.text('peek'));
    await tester.pumpAndSettle();
    expect(top(tester), greaterThan(half));
  });

  group('a drag', () {
    late ScrollController scroll;

    Future<double> pumpList(WidgetTester tester, SheetHeight height) async {
      scroll = ScrollController();
      addTearDown(scroll.dispose);
      await tester.pumpWidget(
        SheetHeights(
          child: MaterialApp(
            home: AppSheet(
              kind: resizable,
              child: Column(
                children: [
                  const SizedBox(height: 90, child: Center(child: Text('bar'))),
                  Expanded(
                    child: ListView.builder(
                      controller: scroll,
                      itemExtent: 50,
                      itemCount: 100,
                      itemBuilder: (context, index) => Text('row $index'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final context = tester.element(find.byType(ListView));
      SheetHeightRequest(height).dispatch(context);
      await tester.pumpAndSettle();
      return tester.getTopLeft(find.text('bar')).dy;
    }

    double top(WidgetTester tester) => tester.getTopLeft(find.text('bar')).dy;

    /// Moves a finger in small steps, as a hand does.
    Future<void> pull(WidgetTester tester, Finder from, double dy) async {
      await tester.timedDrag(
        from,
        Offset(0, dy),
        const Duration(milliseconds: 200),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('on a scrolled list never moves the sheet, however long', (
      tester,
    ) async {
      final full = await pumpList(tester, SheetHeight.full);
      scroll.jumpTo(120);
      await tester.pump();
      await pull(tester, find.byType(ListView), 400);
      expect(scroll.offset, 0);
      expect(top(tester), full);
      // The next one starts at the top of the list.
      await pull(tester, find.byType(ListView), 300);
      expect(top(tester), greaterThan(full));
    });

    testWidgets('up and down again only scrolls', (tester) async {
      final full = await pumpList(tester, SheetHeight.full);
      final finger = await tester.startGesture(
        tester.getCenter(find.byType(ListView)),
      );
      for (final step in [-20, -20, -20, -20, 40, 40, 40, 40, 40, 40]) {
        await finger.moveBy(Offset(0, step.toDouble()));
        await tester.pump(const Duration(milliseconds: 16));
      }
      await finger.up();
      await tester.pumpAndSettle();
      expect(top(tester), full);
    });

    testWidgets('down scrolls back a list on a half sheet', (tester) async {
      final half = await pumpList(tester, SheetHeight.half);
      scroll.jumpTo(300);
      await tester.pump();
      await pull(tester, find.byType(ListView), 150);
      expect(scroll.offset, lessThan(300));
      expect(top(tester), half);
    });

    testWidgets('up on a half sheet raises it', (tester) async {
      final half = await pumpList(tester, SheetHeight.half);
      await pull(tester, find.byType(ListView), -250);
      expect(top(tester), lessThan(half));
    });

    testWidgets('on the bar always moves the sheet', (tester) async {
      final full = await pumpList(tester, SheetHeight.full);
      scroll.jumpTo(300);
      await tester.pump();
      // Below the part that the package takes for the handle.
      expect(tester.getCenter(find.text('bar')).dy - full, lessThan(90));
      await pull(tester, find.text('bar'), 250);
      expect(top(tester), greaterThan(full));
      expect(scroll.offset, 300);
    });
  });

  group('a page that fits', () {
    const screen = Size(390, 800);
    final rows = ValueNotifier(0);

    /// Shows a sheet with a bar of 90 and rows of 50 below it.
    Future<ValueNotifier<SheetHeight>> pumpPage(
      WidgetTester tester,
      SheetKind kind,
      int count, {
      SheetHeight start = SheetHeight.half,
    }) async {
      tester.view
        ..physicalSize = screen
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      rows.value = count;
      final shared = ValueNotifier(start);
      addTearDown(shared.dispose);
      await tester.pumpWidget(
        SheetHeights(
          child: MaterialApp(
            home: SharedHeight(
              height: shared,
              child: AppSheet(
                kind: kind,
                child: FitsSheet(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(
                        height: 90,
                        child: Center(child: Text('bar')),
                      ),
                      Flexible(
                        child: ValueListenableBuilder(
                          valueListenable: rows,
                          builder: (context, count, _) => ListView.builder(
                            shrinkWrap: true,
                            itemExtent: 50,
                            itemCount: count,
                            itemBuilder: (context, index) => Text('row $index'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      return shared;
    }

    /// How much of the screen the sheet covers.
    double height(WidgetTester tester) =>
        screen.height - tester.getCenter(find.text('bar')).dy + 45;

    Future<void> pull(WidgetTester tester, double dy) async {
      await tester.timedDrag(
        find.text('bar'),
        Offset(0, dy),
        const Duration(milliseconds: 200),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('has the height of what it holds', (tester) async {
      await pumpPage(tester, const SheetKind.page(), 4);
      expect(height(tester), closeTo(290, 1));
      // It follows, also while it is open.
      rows.value = 8;
      await tester.pumpAndSettle();
      expect(height(tester), closeTo(490, 1));
      rows.value = 100;
      await tester.pumpAndSettle();
      expect(height(tester), closeTo(688, 1));
      rows.value = 1;
      await tester.pumpAndSettle();
      expect(height(tester), closeTo(140, 1));
    });

    testWidgets('comes up at its height at once', (tester) async {
      await pumpPage(tester, const SheetKind.page(), 4);
      await tester.pumpWidget(const SizedBox.shrink());
      tester.view.physicalSize = screen;
      await tester.pumpWidget(
        const MaterialApp(
          home: AppSheet(
            kind: SheetKind.page(),
            child: FitsSheet(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 90, child: Center(child: Text('bar'))),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump();
      expect(height(tester), closeTo(90, 1));
    });

    testWidgets('follows a page that is built anew', (tester) async {
      tester.view
        ..physicalSize = screen
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      for (final barHeight in [90.0, 200.0]) {
        await tester.pumpWidget(
          MaterialApp(
            home: SheetHeights(
              child: AppSheet(
                kind: const SheetKind.page(),
                child: FitsSheet(
                  child: SizedBox(
                    height: barHeight,
                    child: const Center(child: Text('bar')),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(
          screen.height - tester.getCenter(find.text('bar')).dy,
          closeTo(barHeight / 2, 1),
        );
      }
    });

    testWidgets('that is resizable is no higher than what it holds', (
      tester,
    ) async {
      await pumpPage(tester, resizable, 4);
      // It floats 8 above the edge.
      expect(height(tester), closeTo(298, 1));
      expect(find.text('row 3').hitTestable(), findsOneWidget);
      await pull(tester, -300);
      expect(height(tester), closeTo(298, 1));
      await pull(tester, 200);
      expect(height(tester), closeTo(AppSheet.peekHeight, 1));
      await pull(tester, -200);
      expect(height(tester), closeTo(298, 1));
    });

    testWidgets('that is resizable starts at half when it holds more', (
      tester,
    ) async {
      await pumpPage(tester, resizable, 9);
      expect(height(tester), closeTo(400, 1));
      await pull(tester, -300);
      expect(height(tester), closeTo(540, 1));
      expect(find.text('row 8').hitTestable(), findsOneWidget);
    });

    testWidgets('that is resizable leaves the others as high as they were', (
      tester,
    ) async {
      final shared = await pumpPage(
        tester,
        resizable,
        4,
        start: SheetHeight.full,
      );
      expect(height(tester), closeTo(290, 1));
      expect(shared.value, SheetHeight.full);
      // It can be asked for a height that it does not have.
      const SheetHeightRequest(SheetHeight.half)
          .dispatch(tester.element(find.text('bar')));
      await tester.pumpAndSettle();
      expect(height(tester), closeTo(290, 1));
    });

    testWidgets('that is resizable has one height when it is very low', (
      tester,
    ) async {
      await pumpPage(tester, resizable, 1);
      expect(height(tester), closeTo(148, 1));
      await pull(tester, 100);
      expect(height(tester), closeTo(148, 1));
    });
  });

  testWidgets('focus inside does not move the sheet by itself', (tester) async {
    await pumpSheet(tester);
    final half = top(tester);
    await tester.showKeyboard(find.byType(TextField));
    await tester.pumpAndSettle();
    expect(top(tester), half);
  });

  testWidgets('text does not wrap differently when the sheet gets wider', (
    tester,
  ) async {
    await pumpSheet(tester);
    final half = tester.getSize(find.byType(ListView)).width;
    await tester.tap(find.text('full'));
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(ListView)).width, half);
  });

  testWidgets('screen readers can change the height', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpSheet(tester);
    final half = top(tester);
    final handle = find.semantics.byLabel('Size of the panel');

    tester.semantics.increase(handle);
    await tester.pumpAndSettle();
    expect(handle.evaluate().single.value, 'Whole screen');
    expect(top(tester), lessThan(half));
    for (final expected in ['Half of the screen', 'Small']) {
      tester.semantics.decrease(handle);
      await tester.pumpAndSettle();
      expect(handle.evaluate().single.value, expected);
    }
    expect(top(tester), greaterThan(half));
    semantics.dispose();
  });

  testWidgets('the keyboard can change the height', (tester) async {
    await pumpSheet(tester);
    final half = top(tester);
    Focus.of(tester.element(find.byType(DecoratedBox).last)).requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(top(tester), lessThan(half));
    for (var i = 0; i < 2; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
    }
    expect(top(tester), greaterThan(half));
  });

  testWidgets('screen readers know the height after a drag', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpSheet(tester);
    await tester.dragFrom(Offset(400, top(tester) + 5), const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(
      find.semantics.byLabel('Size of the panel').evaluate().single.value,
      'Whole screen',
    );
    semantics.dispose();
  });

  testWidgets('with reduced motion the sheet jumps', (tester) async {
    await pumpSheet(tester, reduceMotion: true);
    final half = top(tester);
    await tester.tap(find.text('full'));
    await tester.pump();
    await tester.pump();
    expect(top(tester), lessThan(half));
    await tester.pumpAndSettle();
  });
}
