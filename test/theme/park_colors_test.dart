import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/theme/app_theme.dart';
import 'package:wildlog/theme/park_colors.dart';

double _contrast(Color a, Color b) {
  final first = a.computeLuminance();
  final second = b.computeLuminance();
  return (math.max(first, second) + 0.05) / (math.min(first, second) + 0.05);
}

void main() {
  test('a park always has the same colour', () {
    expect(
      ParkColors.of('zion', Brightness.dark),
      ParkColors.of('zion', Brightness.dark),
    );
    expect(ParkColors.onDark, contains(ParkColors.of('zion', Brightness.dark)));
  });

  test('both themes use the same place in their palette', () {
    for (final id in ['zion', 'yosemite', 'acadia']) {
      expect(
        ParkColors.onDark.indexOf(ParkColors.of(id, Brightness.dark)),
        ParkColors.onLight.indexOf(ParkColors.of(id, Brightness.light)),
      );
    }
  });

  test('no colour is listed twice', () {
    expect(ParkColors.onDark.toSet(), hasLength(ParkColors.onDark.length));
    expect(ParkColors.onLight.toSet(), hasLength(ParkColors.onLight.length));
    expect(ParkColors.onLight, hasLength(ParkColors.onDark.length));
  });

  for (final brightness in Brightness.values) {
    test('text can be read on every colour (${brightness.name})', () {
      final colors = switch (brightness) {
        Brightness.dark => ParkColors.onDark,
        Brightness.light => ParkColors.onLight,
      };
      for (final color in colors) {
        expect(
          _contrast(ParkColors.inkOn(brightness), color),
          greaterThanOrEqualTo(4.5),
          reason: '$color',
        );
      }
    });
  }

  for (final (name, theme, colors) in [
    ('light', AppTheme.light(), ParkColors.onLight),
    ('dark', AppTheme.dark(), ParkColors.onDark),
    ('high contrast light', AppTheme.highContrastLight(), ParkColors.onLight),
    ('high contrast dark', AppTheme.highContrastDark(), ParkColors.onDark),
  ]) {
    test('every colour stands out on the grounds of the $name theme', () {
      final scheme = theme.colorScheme;
      // The backdrop, and the month cards and sheets.
      for (final ground in [scheme.surface, scheme.surfaceContainerLow]) {
        for (final color in colors) {
          expect(
            _contrast(color, ground),
            greaterThanOrEqualTo(3),
            reason: '$color on $ground',
          );
        }
      }
    });
  }
}
