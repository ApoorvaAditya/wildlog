import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/theme/app_theme.dart';

/// The screens' app bars are transparent, which Flutter takes for a dark
/// ground: on the light theme it would draw white icons on bone paper.
void main() {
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
