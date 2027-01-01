import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/l10n/park_presentation.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';

void main() {
  final l10n = lookupAppLocalizations(const Locale('en'));

  test('every status has a label; finished ones share blaze', () {
    expect(ParkStatus.values.map((s) => s.label(l10n)), [
      'Completed',
      'Mostly complete',
      'Need to go back',
      'Not visited',
    ]);
    expect(ParkStatus.values.map((s) => s.shortLabel(l10n)), [
      'Completed',
      'Mostly',
      'Go back',
      'Not visited',
    ]);
    final scheme = AppTheme.dark().colorScheme;
    expect(
      ParkStatus.completed.color(scheme),
      ParkStatus.mostlyComplete.color(scheme),
    );
    expect(ParkStatus.values.map((s) => s.color(scheme)).toSet(), hasLength(3));
  });

  test('every failure has a message', () {
    const failures = [
      ParkFailure.catalogUnavailable(),
      ParkFailure.catalogCorrupted(),
      ParkFailure.storage(),
      ParkFailure.corruptedProgress(),
    ];
    expect(failures.map((f) => f.message(l10n)).toSet(), hasLength(4));
  });
}
