import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../helpers/pump_app.dart';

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

  test('the tab icons have a glyph in every vocabulary', () {
    expect(AppIcons.map.sfSymbol, 'map');
    expect(AppIcons.ranking.sfSymbol, 'list.number');
    expect(AppIcons.map.material, isNot(AppIcons.ranking.material));
    expect(AppIcons.map.cupertino, isNot(AppIcons.ranking.cupertino));
  });
}
