import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_photo.dart';
import 'package:wildlog/features/stats/domain/entities/year_in_review.dart';
import 'package:wildlog/features/stats/presentation/widgets/park_photo_stamp.dart';
import 'package:wildlog/features/stats/presentation/widgets/year_stamps_card.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../helpers/pump_app.dart';
import '../../parks/helpers.dart';
import '../../parks/presentation/pages/photo_bundle.dart';
import '../../visits/helpers.dart';

Park _park(String id, String name, {String? credit}) {
  final park = parkOf(id: id, name: name);
  if (credit == null) return park;
  return park.copyWith(
    photo: Some(
      ParkPhoto.create(
        credit: credit,
        alt: 'Red cliffs',
      ).getOrElse((f) => fail('$f')),
    ),
  );
}

/// `count` parks without photos.
List<Park> _parks(int count) => [
  for (var i = 1; i <= count; i++) _park('park-$i', 'Park $i'),
];

YearInReview _year(List<Park> parks) => YearInReview.of(
  year: 2025,
  visits: [visitOf(first: '2025-05-01', last: '2025-05-03')],
  newParks: parks,
);

void main() {
  Future<void> pump(
    WidgetTester tester,
    List<Park> parks, {
    List<Park>? pressed,
    double width = 390,
    double scale = 1,
    TextDirection direction = TextDirection.ltr,
    Locale locale = const Locale('en'),
    ThemeData? theme,
    AssetBundle? bundle,
  }) {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = Size(width, 2000);
    addTearDown(tester.view.reset);
    addTearDown(
      () => imageCache
        ..clear()
        ..clearLiveImages(),
    );
    final card = Scaffold(
      backgroundColor: (theme ?? AppTheme.light()).colorScheme.surface,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(scale)),
            child: Directionality(
              textDirection: direction,
              child: YearStampsCard(
                year: _year(parks),
                onParkSelected: (park) => pressed?.add(park),
              ),
            ),
          ),
        ),
      ),
    );
    return tester.pumpApp(
      bundle == null ? card : DefaultAssetBundle(bundle: bundle, child: card),
      theme: theme,
      locale: locale,
    );
  }

  /// Lets the pictures be read, or fail to be.
  Future<void> load(WidgetTester tester) async {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
  }

  final stamps = find.byType(ParkPhotoStamp);

  testWidgets('an opened year stays open when it is scrolled away', (
    tester,
  ) async {
    await tester.pumpApp(
      Scaffold(
        body: ListView(
          children: [
            YearStampsCard(year: _year(_parks(6)), onParkSelected: (_) {}),
            const SizedBox(height: 5000),
          ],
        ),
      ),
    );
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();
    expect(stamps, findsNWidgets(6));
    await tester.drag(find.byType(ListView), const Offset(0, -4000));
    await tester.pumpAndSettle();
    expect(stamps, findsNothing);
    await tester.drag(find.byType(ListView), const Offset(0, 4000));
    await tester.pumpAndSettle();
    expect(stamps, findsNWidgets(6));
  });

  testWidgets('a year without new parks shows its counts only', (tester) async {
    await pump(tester, []);
    expect(find.text('2025'), findsOneWidget);
    expect(find.bySemanticsLabel('0 new parks'), findsOneWidget);
    expect(find.bySemanticsLabel('1 visit'), findsOneWidget);
    expect(find.bySemanticsLabel('2 nights'), findsOneWidget);
    expect(stamps, findsNothing);
    expect(find.text('See all'), findsNothing);
  });

  for (final count in [1, 4]) {
    testWidgets('$count new parks are all shown, with names', (tester) async {
      await pump(tester, _parks(count));
      expect(stamps, findsNWidgets(count));
      expect(find.text('Park $count'), findsOneWidget);
      expect(find.text('See all'), findsNothing);
      expect(find.text('Hide the new parks'), findsNothing);
    });
  }

  for (final (count, more) in [(5, '+1'), (6, '+2')]) {
    testWidgets('$count new parks show four and open in place', (tester) async {
      await pump(tester, _parks(count));
      expect(stamps, findsNWidgets(4));
      expect(find.text(more), findsOneWidget);
      expect(find.text('Park 1'), findsNothing);

      await tester.tap(
        find.bySemanticsLabel('See all $count new parks of 2025'),
      );
      await tester.pumpAndSettle();
      expect(stamps, findsNWidgets(count));
      expect(find.text('Park $count'), findsOneWidget);
      expect(find.text('See all'), findsNothing);

      await tester.tap(find.text('Hide the new parks'));
      await tester.pumpAndSettle();
      expect(stamps, findsNWidgets(4));
    });
  }

  testWidgets('a stamp opens its park, folded and open', (tester) async {
    final pressed = <Park>[];
    final parks = _parks(5);
    await pump(tester, parks, pressed: pressed);
    await tester.tap(stamps.at(1));
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Park 5'));
    expect(pressed, [parks[1], parks[4]]);
  });

  testWidgets('says the name and the picture', (tester) async {
    final semantics = tester.ensureSemantics();
    final parks = [
      _park('zion', 'Zion', credit: 'NPS / A'),
      _park('acadia', 'Acadia', credit: 'NPS / A'),
      _park('arches', 'Arches', credit: 'NPS / B'),
      _park('denali', 'Denali'),
      _park('olympic', 'Olympic'),
    ];
    await pump(tester, parks, bundle: PhotoBundle(hasFile: true));
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();
    await load(tester);
    final zion = tester.getSemantics(stamps.first).getSemanticsData();
    expect(zion.label, 'Zion. Red cliffs');
    expect(zion.hint, 'Opens the park');
    expect(zion.hasAction(SemanticsAction.tap), isTrue);
    expect(find.bySemanticsLabel('Denali'), findsOneWidget);
    semantics.dispose();
  });

  for (final direction in TextDirection.values) {
    testWidgets('opens and folds bit by bit, ${direction.name}', (
      tester,
    ) async {
      await pump(tester, _parks(6), direction: direction);
      final card = find.byType(YearStampsCard);
      final folded = tester.getSize(card).height;
      final small = tester.getRect(stamps.at(1));

      await tester.tap(find.text('See all'));
      await tester.pump();
      // The open stamp starts where the folded one is.
      final second = find.ancestor(of: find.text('Park 2'), matching: stamps);
      expect(tester.getRect(second).left, closeTo(small.left, 0.5));
      expect(tester.getRect(second).width, closeTo(small.width, 0.5));
      await tester.pump(const Duration(milliseconds: 175));
      final halfway = tester.getSize(card).height;
      final growing = tester.getRect(second).width;
      await tester.pumpAndSettle();
      final open = tester.getSize(card).height;
      expect(halfway, allOf(greaterThan(folded), lessThan(open)));
      final large = tester.getRect(second).width;
      expect(growing, allOf(greaterThan(small.width), lessThan(large)));

      await tester.tap(find.text('Hide the new parks'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 175));
      expect(
        tester.getSize(card).height,
        allOf(greaterThan(folded), lessThan(open)),
      );
      await tester.pumpAndSettle();
      expect(tester.getSize(card).height, folded);
      expect(tester.getRect(stamps.at(1)), small);
    });
  }

  testWidgets('opens at once with reduced motion', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await pump(tester, _parks(6));
    final folded = tester.getSize(find.byType(YearStampsCard)).height;
    await tester.tap(find.text('See all'));
    await tester.pump();
    await tester.pump();
    expect(
      tester.getSize(find.byType(YearStampsCard)).height,
      greaterThan(folded + 50),
    );
    expect(stamps, findsNWidgets(6));
  });

  testWidgets('a picture that cannot be read is drawn, and not described', (
    tester,
  ) async {
    await pump(tester, [
      _park('zion', 'Zion', credit: 'NPS / A'),
    ], bundle: PhotoBundle(hasFile: false));
    await load(tester);
    expect(find.bySemanticsLabel('Zion'), findsOneWidget);
    expect(
      find.descendant(of: stamps, matching: find.byType(Image)),
      findsNothing,
    );
  });

  testWidgets('five tiles share a line on a phone, and two on a narrow one', (
    tester,
  ) async {
    await pump(tester, _parks(6));
    double topOf(Finder finder) => tester.getTopLeft(finder).dy;
    expect(topOf(stamps.at(3)), topOf(stamps.at(0)));
    await pump(tester, _parks(6), width: 320);
    expect(topOf(stamps.at(3)), greaterThan(topOf(stamps.at(0))));
    expect(tester.getSize(stamps.first).width, greaterThanOrEqualTo(48));
  });

  testWidgets('stamps stay small on a wide screen', (tester) async {
    await pump(tester, _parks(6), width: 1200);
    expect(tester.getSize(stamps.first).width, 140);
  });

  for (final (direction, width, locale) in [
    (TextDirection.ltr, 320.0, const Locale('es')),
    (TextDirection.rtl, 390.0, const Locale('en')),
  ]) {
    testWidgets('fits twice the text size, $direction $width', (tester) async {
      await pump(
        tester,
        _parks(6),
        scale: 2,
        width: width,
        direction: direction,
        locale: locale,
      );
      expect(tester.takeException(), isNull);
      final l10n = lookupAppLocalizations(locale);
      await tester.tap(find.text(l10n.statsYearSeeAll));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.ensureVisible(find.text(l10n.statsYearHide));
      expect(stamps, findsNWidgets(6));
    });
  }

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      Future<void> check() async {
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
      }

      await pump(tester, _parks(6), theme: theme);
      await check();
      await tester.tap(find.text('See all'));
      await tester.pumpAndSettle();
      await check();
      semantics.dispose();
    });
  }

  test('the drawn picture repaints for another theme', () {
    final dark = AppTheme.dark().colorScheme;
    final painter = StampScenePainter(inks: dark);
    expect(painter.shouldRepaint(StampScenePainter(inks: dark)), isFalse);
    expect(
      painter.shouldRepaint(
        StampScenePainter(inks: AppTheme.light().colorScheme),
      ),
      isTrue,
    );
  });
}
