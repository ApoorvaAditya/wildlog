import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/config/app_config.dart';
import 'package:template/infrastructure/logging/logging_module.dart';

class _MockReporter extends Mock implements CrashReporter;

class _Module extends LoggingModule;

AppConfig configFor(AppEnvironment environment) => AppConfig.parse(
  appEnv: environment.name,
  apiBaseUrl: 'https://api.example.com',
  sentryDsn: '',
).getOrElse((f) => fail('$f'));

void main() {
  late _MockReporter reporter;

  setUpAll(() => registerFallbackValue(StackTrace.empty));

  setUp(() {
    reporter = _MockReporter();
    when(() => reporter.addBreadcrumb(any())).thenAnswer((_) async {});
    when(() => reporter.recordError(any(), any(), reason: any(named: 'reason')))
        .thenAnswer((_) async {});
  });

  test('the policy follows the build environment', () {
    for (final environment in AppEnvironment.values) {
      final config = configFor(environment);
      expect(
        _Module().logPolicy(config),
        LogPolicy.forEnvironment(environment),
      );
    }
  });

  for (final format in LogFormat.values) {
    test('a $format logger scrubs what the crash reporter receives', () {
      _Module()
          .appLogger(
            reporter,
            LogPolicy(minimumLevel: LogLevel.error, format: format),
            FakeClock(),
            SequentialIdGenerator(),
          )
          .error('failed for a@b.co', error: StateError('token=abc'));

      final captured = verify(
        () => reporter.recordError(
          captureAny(),
          any(),
          reason: captureAny(named: 'reason'),
        ),
      ).captured;
      expect(captured.last, 'failed for [email]');
      expect('${captured.first}', 'StateError: Bad state: token=[redacted]');
    });
  }

  test('warnings reach the reporter even when the console would hide them', () {
    _Module()
        .appLogger(
          reporter,
          const LogPolicy(minimumLevel: LogLevel.error, format: LogFormat.json),
          FakeClock(),
          SequentialIdGenerator(),
        )
        .warning('careful');
    verify(() => reporter.addBreadcrumb('careful')).called(1);
  });
}
