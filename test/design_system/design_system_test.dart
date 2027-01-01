import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton, CNButtonStyle;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/adaptive_pop_up_button.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/design_system/field_segmented_control.dart';
import 'package:wildlog/design_system/ui_style.dart';

import '../helpers/pump_app.dart';

enum _Choice { a, b, c }

void main() {
  group('UiStyle.forPlatform', () {
    test('Apple platforms use native controls, everything else Material', () {
      for (final platform in TargetPlatform.values) {
        final expected =
            platform == TargetPlatform.iOS || platform == TargetPlatform.macOS
            ? UiStyle.apple
            : UiStyle.material;
        expect(
          UiStyle.forPlatform(platform, isWeb: false),
          expected,
          reason: '$platform',
        );
      }
    });

    test('web is always Material (no native views in a browser)', () {
      for (final platform in TargetPlatform.values) {
        expect(UiStyle.forPlatform(platform, isWeb: true), UiStyle.material);
      }
    });
  });

  test('every AppIcon names an SF Symbol', () {
    for (final icon in [AppIcons.add, AppIcons.remove, AppIcons.settings]) {
      expect(icon.sfSymbol, isNotEmpty);
    }
  });

  testWidgets('an AppIcon has the glyph of the platform', (tester) async {
    for (final (platform, glyph) in [
      (TargetPlatform.iOS, AppIcons.check.cupertino),
      (TargetPlatform.android, AppIcons.check.material),
    ]) {
      late IconData seen;
      await tester.pumpApp(
        Builder(
          builder: (context) {
            seen = AppIcons.check.of(context);
            return const SizedBox.shrink();
          },
        ),
        theme: ThemeData(platform: platform),
      );
      await tester.pumpAndSettle();
      expect(seen, glyph);
    }
  });

  Future<void> pumpOn(
    WidgetTester tester,
    TargetPlatform platform,
    Widget child,
  ) async {
    await tester.pumpApp(
      Center(child: child),
      theme: ThemeData(platform: platform),
    );
    // Native controls start internal timers; let them finish.
    await tester.pump(const Duration(seconds: 1));
  }

  group('AdaptiveIconButton', () {
    testWidgets('Material: labeled icon button per emphasis', (tester) async {
      for (final emphasis in ButtonEmphasis.values) {
        await pumpOn(
          tester,
          TargetPlatform.android,
          AdaptiveIconButton(
            icon: AppIcons.add,
            label: 'Add',
            emphasis: emphasis,
            onPressed: () {},
          ),
        );
        expect(find.byTooltip('Add'), findsOneWidget);
        expect(find.byIcon(Icons.add), findsOneWidget);
      }
    });

    testWidgets('Material: null onPressed disables it', (tester) async {
      await pumpOn(
        tester,
        TargetPlatform.android,
        const AdaptiveIconButton(
          icon: AppIcons.add,
          label: 'Add',
          onPressed: null,
        ),
      );
      expect(
        tester.widget<IconButton>(find.byType(IconButton)).onPressed,
        isNull,
      );
    });

    for (final platform in [TargetPlatform.iOS, TargetPlatform.macOS]) {
      testWidgets('$platform: native glass button with label', (tester) async {
        await pumpOn(
          tester,
          platform,
          const AdaptiveIconButton(
            icon: AppIcons.add,
            label: 'Add',
            emphasis: ButtonEmphasis.prominent,
            onPressed: null,
          ),
        );
        final button = tester.widget<CNButton>(find.byType(CNButton));
        expect(button.semanticLabel, 'Add');
        expect(button.icon?.name, AppIcons.add.sfSymbol);
        expect(button.enabled, isFalse);
        expect(button.config.style, CNButtonStyle.prominentGlass);
        expect(find.byType(IconButton), findsNothing);
      });
    }
  });

  group('AdaptiveButton', () {
    testWidgets('Material: filled, tonal or text button', (tester) async {
      final expected = {
        ButtonEmphasis.prominent: FilledButton,
        ButtonEmphasis.standard: FilledButton,
        ButtonEmphasis.subtle: TextButton,
        ButtonEmphasis.destructive: FilledButton,
      };
      for (final MapEntry(key: emphasis, value: type) in expected.entries) {
        await pumpOn(
          tester,
          TargetPlatform.android,
          AdaptiveButton(label: 'Go', emphasis: emphasis, onPressed: () {}),
        );
        expect(find.widgetWithText(type, 'Go'), findsOneWidget);
      }
    });

    testWidgets('iOS: native glass button', (tester) async {
      var taps = 0;
      await pumpOn(
        tester,
        TargetPlatform.iOS,
        AdaptiveButton(label: 'Go', onPressed: () => taps++),
      );
      final button = tester.widget<CNButton>(find.byType(CNButton));
      expect(button.label, 'Go');
      expect(button.enabled, isTrue);
      button.onPressed?.call();
      expect(taps, 1);
    });
  });

  group('native buttons have the colours of the app', () {
    for (final emphasis in ButtonEmphasis.values) {
      for (final (kind, button) in [
        (
          'text',
          AdaptiveButton(label: 'Go', emphasis: emphasis, onPressed: () {}),
        ),
        (
          'icon',
          AdaptiveIconButton(
            icon: AppIcons.add,
            label: 'Go',
            emphasis: emphasis,
            onPressed: () {},
          ),
        ),
      ]) {
        testWidgets('${emphasis.name}, $kind', (tester) async {
          await pumpOn(tester, TargetPlatform.iOS, button);
          final native = tester.widget<CNButton>(find.byType(CNButton));
          final colors = Theme.of(tester.element(find.byType(CNButton)))
              .colorScheme;
          expect(
            (native.tint, native.config.labelColor),
            switch (emphasis) {
              ButtonEmphasis.subtle || ButtonEmphasis.standard => (null, null),
              // iOS chooses the label: see `_appleConfig`.
              ButtonEmphasis.prominent => (colors.primary, null),
              ButtonEmphasis.destructive => (null, colors.error),
            },
          );
        });
      }
    }
  });

  testWidgets('a destructive button that is off is not red', (tester) async {
    for (final button in const [
      AdaptiveButton(
        label: 'Go',
        emphasis: ButtonEmphasis.destructive,
        onPressed: null,
      ),
      AdaptiveIconButton(
        icon: AppIcons.remove,
        label: 'Go',
        emphasis: ButtonEmphasis.destructive,
        onPressed: null,
      ),
    ]) {
      await pumpOn(tester, TargetPlatform.iOS, button);
      final native = tester.widget<CNButton>(find.byType(CNButton));
      expect(native.config.labelColor, isNull);
    }
  });

  group('AdaptivePopUpButton', () {
    for (final platform in [TargetPlatform.iOS, TargetPlatform.android]) {
      testWidgets('${platform.name}: shows the choice and opens a menu', (
        tester,
      ) async {
        _Choice? picked;
        final semantics = tester.ensureSemantics();
        await pumpOn(
          tester,
          platform,
          AdaptivePopUpButton<_Choice>(
            options: [
              for (final value in _Choice.values)
                (value: value, label: value.name.toUpperCase(), locale: null),
            ],
            selected: _Choice.b,
            semanticLabel: 'Choice',
            onChanged: (choice) => picked = choice,
          ),
        );
        expect(find.bySemanticsLabel('Choice, B'), findsOneWidget);
        expect(find.text('C'), findsNothing);

        // The button also closes the menu.
        await tester.tap(find.text('B'));
        await tester.pumpAndSettle();
        expect(find.text('C'), findsOneWidget);
        await tester.tap(find.text('B').first);
        await tester.pumpAndSettle();
        expect(find.text('C'), findsNothing);
        expect(picked, isNull);

        // So does a tap next to it.
        await tester.tap(find.text('B'));
        await tester.pumpAndSettle();
        await tester.tapAt(const Offset(5, 5));
        await tester.pumpAndSettle();
        expect(find.text('C'), findsNothing);
        expect(picked, isNull);

        await tester.tap(find.text('B'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('C'));
        await tester.pumpAndSettle();
        expect(picked, _Choice.c);
        expect(find.text('C'), findsNothing);
        semantics.dispose();
      });
    }
  });

  group('FieldSegmentedControl', () {
    Future<List<_Choice>> pump(
      WidgetTester tester, {
      List<_Choice> values = _Choice.values,
      bool isStill = false,
    }) async {
      final picked = <_Choice>[];
      var selected = _Choice.b;
      await pumpOn(
        tester,
        TargetPlatform.iOS,
        Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(disableAnimations: isStill),
            child: StatefulBuilder(
              builder: (context, setState) => FieldSegmentedControl<_Choice>(
                values: values,
                selected: selected,
                labelOf: (c) => c.name.toUpperCase(),
                semanticLabel: 'Choice',
                onChanged: (value) => setState(() {
                  picked.add(value);
                  selected = value;
                }),
              ),
            ),
          ),
        ),
      );
      return picked;
    }

    double raisedAt(WidgetTester tester) => tester
        .getCenter(
          find.descendant(
            of: find.byType(FractionallySizedBox),
            matching: find.byType(DecoratedBox),
          ),
        )
        .dx;

    testWidgets('the raised part moves to the value tapped', (tester) async {
      final picked = await pump(tester);
      double centerOf(String label) => tester.getCenter(find.text(label)).dx;
      expect(raisedAt(tester), moreOrLessEquals(centerOf('B'), epsilon: 1));
      await tester.tap(find.text('C'));
      await tester.pumpAndSettle();
      expect(picked, [_Choice.c]);
      expect(raisedAt(tester), moreOrLessEquals(centerOf('C'), epsilon: 1));
    });

    testWidgets('with reduced motion it is there at once', (tester) async {
      await pump(tester, isStill: true);
      await tester.tap(find.text('A'));
      await tester.pump();
      await tester.pump();
      expect(
        raisedAt(tester),
        moreOrLessEquals(tester.getCenter(find.text('A')).dx, epsilon: 1),
      );
    });

    testWidgets('one value fills it', (tester) async {
      await pump(tester, values: [_Choice.b]);
      expect(tester.takeException(), isNull);
      expect(
        raisedAt(tester),
        moreOrLessEquals(tester.getCenter(find.text('B')).dx, epsilon: 1),
      );
    });

    testWidgets('is a group of exclusive buttons, big enough to tap', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      await pump(tester);
      expect(find.bySemanticsLabel('Choice'), findsOneWidget);
      for (final label in ['A', 'B', 'C']) {
        expect(
          tester.getSemantics(find.text(label)),
          isSemantics(
            label: label,
            isButton: true,
            isSelected: label == 'B',
            isInMutuallyExclusiveGroup: true,
            hasTapAction: true,
          ),
        );
      }
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  });
}
