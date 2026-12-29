import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton, CNButtonStyle, CNSegmentedControl;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template/design_system/adaptive_buttons.dart';
import 'package:template/design_system/adaptive_pop_up_button.dart';
import 'package:template/design_system/adaptive_segmented_control.dart';
import 'package:template/design_system/app_icon.dart';
import 'package:template/design_system/ui_style.dart';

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

  group('AdaptiveSegmentedControl', () {
    AdaptiveSegmentedControl<_Choice> control(
      ValueChanged<_Choice> onChanged,
    ) => AdaptiveSegmentedControl<_Choice>(
      values: _Choice.values,
      selected: _Choice.b,
      labelOf: (c) => c.name.toUpperCase(),
      semanticLabel: 'Choice',
      onChanged: onChanged,
    );

    testWidgets('Material: tapping a segment reports its value', (
      tester,
    ) async {
      _Choice? picked;
      await pumpOn(tester, TargetPlatform.android, control((c) => picked = c));
      await tester.tap(find.text('C'));
      expect(picked, _Choice.c);
    });

    testWidgets('iOS: native control with labels and selection', (
      tester,
    ) async {
      _Choice? picked;
      await pumpOn(tester, TargetPlatform.iOS, control((c) => picked = c));
      final native = tester.widget<CNSegmentedControl>(
        find.byType(CNSegmentedControl),
      );
      expect(native.labels, ['A', 'B', 'C']);
      expect(native.selectedIndex, 1);
      expect(native.semanticLabel, 'Choice');
      native.onValueChanged(2);
      expect(picked, _Choice.c);
    });
  });

  test('the segmented control height depends on native vs fallback', () {
    expect(AdaptiveSegmentedControl.appleHeight(nativeControls: true), 32);
    expect(AdaptiveSegmentedControl.appleHeight(nativeControls: false), 48);
  });
}
