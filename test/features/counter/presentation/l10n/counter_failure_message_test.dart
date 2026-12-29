import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template/features/counter/domain/failures/counter_failure.dart';
import 'package:template/features/counter/presentation/l10n/counter_failure_message.dart';
import 'package:template/infrastructure/reporting/no_op_crash_reporter.dart';
import 'package:template/l10n/l10n.dart';

void main() {
  test('every counter failure has a distinct English message', () async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    final messages = const [
      CounterFailure.storage(),
      CounterFailure.corruptedData(),
      CounterFailure.invalidValue(
        ValueFailure.belowMinimum(failedValue: -1, min: 0),
      ),
      CounterFailure.invalidValue(
        ValueFailure.aboveMaximum(failedValue: 11, max: 10),
      ),
    ].map((f) => f.message(l10n)).toList();
    expect(messages, everyElement(isNotEmpty));
    expect(messages.toSet(), hasLength(messages.length));
    expect(messages[2], contains('0'));
    expect(messages[3], contains('10'));
    expect(
      const CounterFailure.invalidValue(
        ValueFailure.invalidFormat(failedValue: 1),
      ).message(l10n),
      messages[1],
    );
  });

  test('the no-op crash reporter accepts everything silently', () async {
    const reporter = NoOpCrashReporter();
    await expectLater(
      reporter.recordError(Exception('x'), null, reason: 'r'),
      completes,
    );
    await expectLater(reporter.addBreadcrumb('b'), completes);
    await expectLater(reporter.setUserId(const None()), completes);
  });
}
