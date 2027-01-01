import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/theme/app_theme.dart';

/// The screens' app bars are transparent, which Flutter takes for a dark
/// ground: on the light theme it would draw white icons on bone paper.
void main() {
  testWidgets('the title of an app bar is title sized', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(appBar: AppBar(title: const Text('Edit visit'))),
      ),
    );
    final title = tester.renderObject<RenderParagraph>(find.text('Edit visit'));
    expect(title.text.style?.fontSize, 22);
  });

  for (final (name, theme, ground, icons) in [
    ('light', AppTheme.light(), Brightness.light, Brightness.dark),
    ('dark', AppTheme.dark(), Brightness.dark, Brightness.light),
  ]) {
    for (final (screen, appBar) in [
      ('with an app bar', AppBar()),
      ('without one', null),
    ]) {
      testWidgets('status bar icons show on a $name screen $screen', (
        tester,
      ) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: theme,
            home: ContourBackdrop(child: Scaffold(appBar: appBar)),
          ),
        );
        await tester.pumpAndSettle();

        final style = SystemChrome.latestStyle;
        expect(style?.statusBarBrightness, ground);
        expect(style?.statusBarIconBrightness, icons);
      });
    }
  }
}
