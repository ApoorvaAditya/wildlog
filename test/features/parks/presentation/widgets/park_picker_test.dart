import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/grouped_list.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_picker.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../helpers.dart';

const Size _phone = Size(390, 720);

/// More parks than fit on a phone.
ParkCatalog _manyParks() => catalogOf([
  for (var i = 0; i < 30; i++)
    parkOf(id: 'park-$i', name: 'Park ${i.toString().padLeft(2, '0')}'),
]);

/// Opens the picker over a screen, and returns where its answers arrive.
Future<List<Option<Park>>> _open(
  WidgetTester tester, {
  ParkCatalog? catalog,
  ThemeData? theme,
  double scale = 1,
  TextDirection direction = TextDirection.ltr,
}) async {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = _phone;
  addTearDown(tester.view.reset);
  final answers = <Option<Park>>[];
  await tester.pumpWidget(
    MaterialApp(
      theme: theme ?? AppTheme.light(),
      locale: const Locale('en'),
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(scale)),
        child: Directionality(
          textDirection: direction,
          child: child ?? const SizedBox.shrink(),
        ),
      ),
      home: Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              answers.add(await pickPark(context, catalog ?? catalogOf()));
            },
            child: const Text('open'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  return answers;
}

/// What scrolls in the picker: the title, the search field and the parks.
final Finder _sheet = find.byType(SingleChildScrollView);

Future<void> _scrollToEnd(WidgetTester tester) async {
  for (var i = 0; i < 4; i++) {
    await tester.fling(_sheet, const Offset(0, -600), 3000);
    await tester.pumpAndSettle();
  }
}

void main() {
  testWidgets('lists every park under a title and a search field', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await _open(tester);

    expect(
      tester.getSemantics(find.text('Which park did you visit?')),
      isSemantics(isHeader: true),
    );
    expect(find.widgetWithText(TextField, 'Search parks'), findsOneWidget);
    for (final park in sampleParks) {
      expect(find.widgetWithText(GroupedRow, park.name.value), findsOneWidget);
    }
    semantics.dispose();
  });

  testWidgets('search ignores case and surrounding spaces', (tester) async {
    await _open(tester);

    await tester.enterText(find.byType(TextField), '  yOsEm  ');
    await tester.pump();

    expect(find.widgetWithText(GroupedRow, 'Yosemite'), findsOneWidget);
    expect(find.byType(GroupedRow), findsOneWidget);

    await tester.enterText(find.byType(TextField), '   ');
    await tester.pump();
    expect(find.byType(GroupedRow), findsNWidgets(3));
  });

  testWidgets('search ignores accents', (tester) async {
    await _open(
      tester,
      catalog: catalogOf([
        ...sampleParks,
        parkOf(id: 'n', name: "Nááts'įhch'oh"),
      ]),
    );

    await tester.enterText(find.byType(TextField), 'naats’ih');
    await tester.pump();
    expect(find.widgetWithText(GroupedRow, "Nááts'įhch'oh"), findsOneWidget);
    expect(find.byType(GroupedRow), findsOneWidget);
  });

  testWidgets('says when no park has the name', (tester) async {
    await _open(tester);

    await tester.enterText(find.byType(TextField), 'atlantis');
    await tester.pump();

    expect(find.text('No park has that name.'), findsOneWidget);
    expect(find.byType(GroupedRow), findsNothing);
  });

  testWidgets('picking a park returns it', (tester) async {
    final answers = await _open(tester);

    await tester.tap(find.text('Yosemite'));
    await tester.pumpAndSettle();

    expect(find.byType(ParkPicker), findsNothing);
    expect(answers.single.map((park) => park.id.value), const Some('yosemite'));
  });

  testWidgets('closing the sheet returns none', (tester) async {
    final answers = await _open(tester);

    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    expect(find.byType(ParkPicker), findsNothing);
    expect(answers, [const Option<Park>.none()]);
  });

  testWidgets('the last park can be scrolled above the keyboard', (
    tester,
  ) async {
    const keyboard = 300.0;
    final answers = await _open(tester, catalog: _manyParks());
    tester.view.viewInsets = const FakeViewPadding(bottom: keyboard);
    await tester.pumpAndSettle();

    await _scrollToEnd(tester);

    final last = find.widgetWithText(GroupedRow, 'Park 29');
    expect(
      tester.getRect(last).bottom,
      lessThanOrEqualTo(_phone.height - keyboard),
    );
    await tester.tap(last);
    await tester.pumpAndSettle();
    expect(answers.single.map((park) => park.id.value), const Some('park-29'));
  });

  testWidgets('the last park clears the home indicator', (tester) async {
    const indicator = 34.0;
    tester.view.padding = const FakeViewPadding(bottom: indicator);
    tester.view.viewPadding = const FakeViewPadding(bottom: indicator);
    await _open(tester, catalog: _manyParks());

    await _scrollToEnd(tester);

    expect(
      tester.getRect(find.widgetWithText(GroupedRow, 'Park 29')).bottom,
      lessThanOrEqualTo(_phone.height - indicator),
    );
  });

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await _open(tester, theme: theme);

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }

  group('at 2x text with the keyboard open', () {
    const keyboard = 300.0;

    // The app's own fonts: the test font is far wider, and would wrap the
    // title onto twice as many lines as a phone does.
    setUpAll(() async {
      TestWidgetsFlutterBinding.ensureInitialized();
      for (final (family, asset) in [
        ('ZillaSlab', 'assets/fonts/ZillaSlab-Bold.ttf'),
        ('Overpass', 'assets/fonts/Overpass-Variable.ttf'),
      ]) {
        await (FontLoader(family)..addFont(rootBundle.load(asset))).load();
      }
    });

    Future<void> search(
      WidgetTester tester,
      TextDirection direction,
      String query,
    ) async {
      await _open(tester, scale: 2, direction: direction);
      tester.view.viewInsets = const FakeViewPadding(bottom: keyboard);
      await tester.enterText(find.byType(TextField), query);
      await tester.pumpAndSettle();
    }

    for (final direction in TextDirection.values) {
      testWidgets('a result can be seen whole (${direction.name})', (
        tester,
      ) async {
        await search(tester, direction, 'zion');
        await _scrollToEnd(tester);

        expect(tester.takeException(), isNull);
        final list = tester.getRect(_sheet);
        final tile = tester.getRect(find.byType(GroupedRow));
        expect(tile.top, greaterThanOrEqualTo(list.top), reason: '$list');
        expect(tile.bottom, lessThanOrEqualTo(_phone.height - keyboard));
      });

      testWidgets('the empty message can be seen (${direction.name})', (
        tester,
      ) async {
        await search(tester, direction, 'atlantis');
        await _scrollToEnd(tester);

        expect(tester.takeException(), isNull);
        const message = 'No park has that name.';
        // The paragraph is taller than its text, so measure its glyphs.
        final paragraph = tester.renderObject<RenderParagraph>(
          find.text(message),
        );
        final lowest = paragraph
            .getBoxesForSelection(
              const TextSelection(baseOffset: 0, extentOffset: message.length),
            )
            .map((box) => box.bottom)
            .reduce(math.max);
        expect(
          paragraph.localToGlobal(Offset(0, lowest)).dy,
          lessThanOrEqualTo(_phone.height - keyboard),
        );
      });
    }
  });
}
