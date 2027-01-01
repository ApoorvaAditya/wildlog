import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton, CNSegmentedControl;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/adaptive_segmented_control.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../helpers/pump_app.dart';

enum _Choice { a, b }

Future<void> _pumpOnIos(WidgetTester tester, Widget child) async {
  await tester.pumpApp(
    Center(child: child),
    theme: ThemeData(platform: TargetPlatform.iOS),
  );
  // Native controls start internal timers; let them finish.
  await tester.pump(const Duration(seconds: 1));
}

void main() {
  for (final emphasis in ButtonEmphasis.values) {
    testWidgets('native buttons use the font of the app (${emphasis.name})', (
      tester,
    ) async {
      for (final button in [
        AdaptiveButton(label: 'Go', emphasis: emphasis, onPressed: () {}),
        AdaptiveIconButton(
          icon: AppIcons.add,
          label: 'Go',
          emphasis: emphasis,
          onPressed: () {},
        ),
      ]) {
        await _pumpOnIos(tester, button);
        final native = tester.widget<CNButton>(find.byType(CNButton));
        expect(native.config.labelFontFamily, AppTheme.bodyFont);
      }
    });
  }

  testWidgets('a native icon is smaller than its button', (tester) async {
    await _pumpOnIos(
      tester,
      AdaptiveIconButton(
        icon: AppIcons.settings,
        label: 'Settings',
        onPressed: () {},
      ),
    );

    final native = tester.widget<CNButton>(find.byType(CNButton));
    expect(native.icon?.size, AdaptiveIconButton.appleIconSize);
    expect(AdaptiveIconButton.appleIconSize, 17);
  });

  testWidgets('the native segmented control uses the font of the app', (
    tester,
  ) async {
    await _pumpOnIos(
      tester,
      AdaptiveSegmentedControl<_Choice>(
        values: _Choice.values,
        selected: _Choice.a,
        labelOf: (choice) => choice.name,
        semanticLabel: 'Choice',
        onChanged: (_) {},
      ),
    );

    final native = tester.widget<CNSegmentedControl>(
      find.byType(CNSegmentedControl),
    );
    expect(native.labelFontFamily, AppTheme.bodyFont);
    expect(native.selectedLabelFontFamily, AppTheme.bodyFont);
  });

  test('the tab icons have a glyph in every vocabulary', () {
    expect(AppIcons.map.sfSymbol, 'map');
    expect(AppIcons.ranking.sfSymbol, 'list.number');
    expect(AppIcons.map.material, isNot(AppIcons.ranking.material));
    expect(AppIcons.map.cupertino, isNot(AppIcons.ranking.cupertino));
  });
}
