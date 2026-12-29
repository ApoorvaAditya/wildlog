import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/infrastructure/logging/crash_reporting_app_logger.dart';

class _MockLogger extends Mock implements AppLogger;

class _MockReporter extends Mock implements CrashReporter;

void main() {
  late _MockLogger inner;
  late _MockReporter reporter;
  late CrashReportingAppLogger logger;

  setUpAll(() => registerFallbackValue(StackTrace.empty));

  setUp(() {
    inner = _MockLogger();
    reporter = _MockReporter();
    when(() => reporter.addBreadcrumb(any())).thenAnswer((_) async {});
    when(() => reporter.recordError(any(), any(), reason: any(named: 'reason')))
        .thenAnswer((_) async {});
    logger = CrashReportingAppLogger(inner, reporter);
  });

  test('debug and info only reach the inner logger', () {
    logger
      ..debug('d')
      ..info('i');
    verify(() => inner.debug('d', fields: {})).called(1);
    verify(() => inner.info('i', fields: {})).called(1);
    verifyZeroInteractions(reporter);
  });

  test('warning also adds a breadcrumb', () {
    logger.warning('w');
    verify(() => inner.warning('w', fields: {})).called(1);
    verify(() => reporter.addBreadcrumb('w')).called(1);
  });

  test('error reports the given error', () {
    final error = StateError('boom');
    logger.error('failed', error: error, stackTrace: StackTrace.empty);
    verify(
      () => reporter.recordError(error, StackTrace.empty, reason: 'failed'),
    ).called(1);
  });

  test('error without an exception reports a LoggedError', () {
    logger.error('no exception');
    final captured = verify(
      () => reporter.recordError(captureAny(), any(), reason: 'no exception'),
    ).captured;
    expect(captured.single, isA<LoggedError>());
  });
}
