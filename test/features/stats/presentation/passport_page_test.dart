import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/stats/domain/entities/visit_totals.dart';
import 'package:wildlog/features/stats/presentation/widgets/distance_units.dart';
import 'package:wildlog/features/stats/presentation/widgets/passport_ink.dart';
import 'package:wildlog/features/stats/presentation/widgets/passport_page.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../helpers/pump_app.dart';
import '../../visits/helpers.dart';

final VisitTotals _totals = VisitTotals.of([
  visitOf(first: '2025-05-01', last: '2025-05-03'),
]);

void main() {
  Future<void> pump(
    WidgetTester tester, {
    VisitTotals? totals,
    Option<int> since = const Some(2025),
    double width = 390,
    double scale = 1,
    TextDirection direction = TextDirection.ltr,
    Locale locale = const Locale('en'),
    ThemeData? theme,
  }) {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = Size(width, 2000);
    addTearDown(tester.view.reset);
    return tester.pumpApp(
      Scaffold(
        backgroundColor: (theme ?? AppTheme.light()).colorScheme.surface,
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Builder(
            builder: (context) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(scale)),
              child: Directionality(
                textDirection: direction,
                child: PassportPage(
                  totals: totals ?? _totals,
                  since: since,
                  units: DistanceUnits.imperial,
                ),
              ),
            ),
          ),
        ),
      ),
      theme: theme,
      locale: locale,
    );
  }

  final postmark = find.byWidgetPredicate(
    (widget) => widget is CustomPaint && widget.painter is PostmarkPainter,
  );

  testWidgets('says each figure as one sentence', (tester) async {
    await pump(tester);
    for (final sentence in [
      '3 days in national parks since 2025',
      '1 visit',
      '2 nights',
      '0 passport stamps',
      '0 magnets',
    ]) {
      expect(find.bySemanticsLabel(sentence), findsOneWidget);
    }
    expect(postmark, findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('hike')), findsNothing);
  });

  testWidgets('without a visit there is no year', (tester) async {
    await pump(tester, totals: VisitTotals.of([]), since: const None());
    expect(find.bySemanticsLabel('0 days in parks'), findsOneWidget);
    final painter = tester.widget<CustomPaint>(postmark).painter;
    expect(
      painter,
      isA<PostmarkPainter>().having((p) => p.bottom, 'bottom', const None()),
    );
  });

  for (final (name, width, scale) in [
    ('large text', 390.0, 2.0),
    ('a narrow page', 280.0, 1.0),
  ]) {
    testWidgets('$name has plain figures in place of stamps', (tester) async {
      await pump(tester, width: width, scale: scale);
      expect(tester.takeException(), isNull);
      expect(postmark, findsNothing);
      expect(find.text('National parks'), findsOneWidget);
      expect(
        find.bySemanticsLabel('3 days in national parks since 2025'),
        findsOneWidget,
      );
      expect(find.bySemanticsLabel('2 nights'), findsOneWidget);
    });
  }

  for (final direction in TextDirection.values) {
    testWidgets('Spanish fits, $direction', (tester) async {
      await pump(tester, locale: const Locale('es'), direction: direction);
      expect(tester.takeException(), isNull);
      expect(postmark, findsOneWidget);
      await pump(
        tester,
        locale: const Locale('es'),
        direction: direction,
        width: 320,
        scale: 2,
      );
      expect(tester.takeException(), isNull);
    });
  }

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await pump(tester, theme: theme);
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }

  group('PostmarkPainter', () {
    const radius = 66.5;
    final ink = AppTheme.light().colorScheme.primary;
    PostmarkPainter painter({String top = 'A', String bottom = 'B'}) =>
        PostmarkPainter(
          top: top,
          bottom: Some(bottom),
          style: TextStyle(fontSize: 12, color: ink),
          ink: ink,
        );

    test('shrinks lettering that would run into the stars', () {
      expect(PostmarkPainter.fitOf(100, radius), 1);
      const long = PostmarkPainter.maxSweep * radius * 2;
      expect(PostmarkPainter.fitOf(long, radius), closeTo(0.5, 1e-9));
      expect(PostmarkPainter.maxSweep, lessThan(math.pi));
    });

    test('paints short and long lettering', () {
      for (final text in ['A', 'PARQUES NACIONALES ' * 3]) {
        final recorder = PictureRecorder();
        painter(
          top: text,
          bottom: text,
        ).paint(Canvas(recorder), const Size.square(160));
        recorder.endRecording().dispose();
      }
    });

    test('repaints when what it shows changes', () {
      expect(painter().shouldRepaint(painter()), isFalse);
      expect(painter().shouldRepaint(painter(top: 'C')), isTrue);
      expect(painter().shouldRepaint(painter(bottom: 'C')), isTrue);
    });
  });

  test('the ink painters repaint for other colours and shapes', () {
    final light = AppTheme.light().colorScheme;
    final frame = CancelPainter(ink: light.primary, isOval: false);
    expect(
      frame.shouldRepaint(CancelPainter(ink: light.primary, isOval: false)),
      isFalse,
    );
    expect(
      frame.shouldRepaint(CancelPainter(ink: light.primary, isOval: true)),
      isTrue,
    );
    final specks = DryInkPainter(paper: light.surface);
    expect(specks.shouldRepaint(DryInkPainter(paper: light.surface)), isFalse);
    expect(specks.shouldRepaint(DryInkPainter(paper: light.primary)), isTrue);
  });
}
