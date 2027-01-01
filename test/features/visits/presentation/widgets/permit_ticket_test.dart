import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/user_text.dart';
import 'package:wildlog/features/visits/presentation/widgets/permit_paper.dart';
import 'package:wildlog/features/visits/presentation/widgets/permit_ticket.dart';
import 'package:wildlog/theme/app_theme.dart';
import 'package:wildlog/theme/field_colors.dart';

import '../../../../helpers/pump_app.dart';
import '../../helpers.dart';

/// A permit with one of each of its controls.
Widget _permit({List<String>? log, bool on = false, String name = 'Sam'}) =>
    Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: PermitTicket(
            stub: [
              const PermitLabel('Park'),
              Wrap(
                children: [
                  PermitDateField(
                    label: 'Arrive',
                    date: dayOf('2026-12-30'),
                    onPressed: () => log?.add('arrive'),
                  ),
                ],
              ),
            ],
            body: [
              PermitChip(
                label: UserText(name),
                removeLabel: 'Remove $name',
                onRemoved: () => log?.add('remove'),
              ),
              PermitAddButton(
                label: 'Add person',
                onPressed: () => log?.add('add'),
              ),
              PermitSwitch(
                label: 'Magnet',
                value: on,
                onChanged: (value) => log?.add('magnet $value'),
              ),
            ],
          ),
        ),
      ),
    );

/// The theme the permit's contents see.
ThemeData _ink(WidgetTester tester) =>
    Theme.of(tester.element(find.text('Park')));

void main() {
  final themes = {
    'light': AppTheme.light(),
    'dark': AppTheme.dark(),
    'high contrast light': AppTheme.highContrastLight(),
    'high contrast dark': AppTheme.highContrastDark(),
  };

  for (final MapEntry(key: name, value: theme) in themes.entries) {
    testWidgets('is dark ink on light paper, $name', (tester) async {
      await tester.pumpApp(_permit(), theme: theme);
      final ink = _ink(tester);
      expect(ink.brightness, Brightness.light);
      expect(ink.colorScheme.onSurface, FieldColors.spruce);
      expect(ink.colorScheme.primaryContainer, FieldColors.blaze);
      expect(
        ink.colorScheme.surface == FieldColors.bone,
        theme.brightness == Brightness.dark,
        reason: 'whiter than the ground in daylight',
      );
    });

    testWidgets('meets the accessibility guidelines, $name', (tester) async {
      final semantics = tester.ensureSemantics();
      for (final on in [false, true]) {
        await tester.pumpApp(
          _permit(on: on),
          theme: theme.copyWith(
            scaffoldBackgroundColor: theme.colorScheme.surface,
          ),
        );
        await tester.pumpAndSettle();
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
      }
      semantics.dispose();
    });
  }

  testWidgets('high contrast asked of the system reaches the paper', (
    tester,
  ) async {
    await tester.pumpApp(
      MediaQuery(
        data: const MediaQueryData(highContrast: true),
        child: _permit(),
      ),
    );
    expect(
      _ink(tester).colorScheme.primary,
      AppTheme.highContrastLight().colorScheme.primary,
    );
  });

  testWidgets('has no native controls on Apple, which would follow the '
      "app's dark look", (tester) async {
    await tester.pumpApp(
      _permit(),
      theme: AppTheme.dark().copyWith(platform: TargetPlatform.iOS),
    );
    expect(_ink(tester).platform, TargetPlatform.iOS);
    expect(find.byType(CNButton), findsNothing);
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('its controls work and say what they are', (tester) async {
    final semantics = tester.ensureSemantics();
    final log = <String>[];
    await tester.pumpApp(_permit(log: log));
    final date = find.bySemanticsLabel('Arrive, Dec 30, 2026');
    expect(tester.getSemantics(date), isSemantics(isButton: true));
    expect(
      tester.getSemantics(find.bySemanticsLabel('Magnet')),
      isSemantics(hasToggledState: true, isToggled: false),
    );
    // As a screen reader presses them.
    tester.semantics.tap(find.semantics.byLabel('Arrive, Dec 30, 2026'));
    tester.semantics.tap(find.semantics.byLabel('Magnet'));
    // And as a finger does.
    await tester.tap(find.text('Dec 30, 2026'));
    await tester.tap(find.byTooltip('Remove Sam'));
    await tester.tap(find.text('Add person'));
    await tester.tap(find.text('Magnet'));
    expect(log, [
      'arrive',
      'magnet true',
      'arrive',
      'remove',
      'add',
      'magnet true',
    ]);
    semantics.dispose();
  });

  testWidgets('the tick shows what is on, not only the colour', (tester) async {
    await tester.pumpApp(_permit());
    expect(find.byIcon(Icons.check), findsNothing);
    await tester.pumpApp(_permit(on: true));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.check), findsOneWidget);
  });

  for (final direction in TextDirection.values) {
    testWidgets('the label makes room for the tick, ${direction.name}', (
      tester,
    ) async {
      Future<void> pump({required bool on, bool still = false}) =>
          tester.pumpApp(
            Directionality(
              textDirection: direction,
              child: MediaQuery(
                data: MediaQueryData(disableAnimations: still),
                child: _permit(on: on),
              ),
            ),
          );
      final label = find.text('Magnet');
      final tick = find.byIcon(Icons.check);
      double middle() => tester.getCenter(find.byType(PermitSwitch)).dx;
      // How far the label is from the middle, towards the reading end.
      double shift() =>
          (tester.getCenter(label).dx - middle()) *
          (direction == TextDirection.ltr ? 1 : -1);

      await pump(on: false);
      expect(shift(), moreOrLessEquals(0, epsilon: 0.01));

      await pump(on: true);
      await tester.pump(PermitSwitch.tickDuration ~/ 4);
      final early = shift();
      expect(early, greaterThan(0));
      final opacity = tester.widget<Opacity>(
        find.ancestor(of: tick, matching: find.byType(Opacity)).first,
      );
      expect(opacity.opacity, inExclusiveRange(0, 1));

      await tester.pumpAndSettle();
      final end = shift();
      expect(end, greaterThan(early));
      // Tick and label are centred together.
      final both = tester.getRect(tick).expandToInclude(tester.getRect(label));
      expect(both.center.dx, moreOrLessEquals(middle(), epsilon: 0.01));
      expect(
        tester.getCenter(tick).dx < tester.getCenter(label).dx,
        direction == TextDirection.ltr,
      );

      await pump(on: false);
      await tester.pumpAndSettle();
      expect(shift(), moreOrLessEquals(0, epsilon: 0.01));
      expect(tick, findsNothing);

      // With reduced motion it is there at once.
      await pump(on: false, still: true);
      await pump(on: true, still: true);
      await tester.pump();
      expect(shift(), moreOrLessEquals(end, epsilon: 0.01));
    });
  }

  testWidgets('a day stays on one line in half a narrow phone', (tester) async {
    await tester.pumpApp(
      Scaffold(
        body: Center(
          child: SizedBox(
            width: 100,
            child: PermitDateField(
              label: 'Arrive',
              date: dayOf('2026-12-30'),
              onPressed: () {},
            ),
          ),
        ),
      ),
    );
    final day = find.text('Dec 30, 2026');
    final box = find.byType(PermitWell);
    expect(tester.getSize(box).height, kMinInteractiveDimension);
    expect(
      tester.getRect(day).right,
      lessThanOrEqualTo(tester.getRect(box).right),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('the tear joins the stub to the body, its notches with it', (
    tester,
  ) async {
    await tester.pumpApp(_permit());
    Rect band(PermitPart part) => tester.getRect(
      find.byWidgetPredicate(
        (w) => switch (w) {
          CustomPaint(painter: PermitPaperPainter(part: final p)) => p == part,
          _ => false,
        },
      ),
    );
    final tear = band(PermitPart.tear);
    expect(tear.height, PermitTicket.tearHeight);
    expect(band(PermitPart.stub).bottom, tear.top);
    expect(band(PermitPart.body).top, tear.bottom);
    expect(band(PermitPart.stub).width, tear.width);
  });

  for (final direction in TextDirection.values) {
    testWidgets('fits long names at 2x text, ${direction.name}', (
      tester,
    ) async {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(320, 1200);
      addTearDown(tester.view.reset);
      await tester.pumpApp(
        Directionality(
          textDirection: direction,
          child: MediaQuery(
            data: const MediaQueryData(textScaler: TextScaler.linear(2)),
            child: _permit(name: 'Bartholomew Featherstonehaugh ' * 2),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  }
}
