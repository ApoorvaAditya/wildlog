import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logger/logger.dart' as pkg;
import 'package:mocktail/mocktail.dart';
import 'package:template/infrastructure/logging/console_app_logger.dart';

class _MockLogger extends Mock implements pkg.Logger;

void main() {
  late _MockLogger sink;
  late FakeClock clock;
  final session = SequentialIdGenerator().next();

  setUpAll(() => registerFallbackValue(pkg.Level.debug));

  setUp(() {
    sink = _MockLogger();
    clock = FakeClock(DateTime.utc(2025, 2, 3, 4, 5, 6));
  });

  ConsoleAppLogger logger(LogLevel minimum, LogFormat format) =>
      ConsoleAppLogger(
        sink,
        LogPolicy(minimumLevel: minimum, format: format),
        clock,
        session,
      );

  group('readable', () {
    test('forwards each level, with fields appended', () {
      final error = StateError('x');
      logger(LogLevel.debug, LogFormat.readable)
        ..debug('d')
        ..info('i', fields: {'a': 1})
        ..warning('w', error: error, stackTrace: StackTrace.empty)
        ..error('e', error: error, stackTrace: StackTrace.empty);

      verify(() => sink.log(pkg.Level.debug, 'd')).called(1);
      verify(() => sink.log(pkg.Level.info, 'i {a: 1}')).called(1);
      verify(
        () => sink.log(
          pkg.Level.warning,
          'w',
          error: error,
          stackTrace: StackTrace.empty,
        ),
      ).called(1);
      verify(
        () => sink.log(
          pkg.Level.error,
          'e',
          error: error,
          stackTrace: StackTrace.empty,
        ),
      ).called(1);
    });
  });

  group('json', () {
    test('writes one structured object per line', () {
      logger(LogLevel.debug, LogFormat.json).error(
        'failed',
        error: StateError('boom'),
        stackTrace: StackTrace.empty,
        fields: {'requestId': 'r1', 'when': DateTime.utc(2000)},
      );
      final line =
          verify(() => sink.log(pkg.Level.error, captureAny<dynamic>()))
                  .captured
                  .single
              as String;
      final json = jsonDecode(line) as Map<String, dynamic>;
      expect(json['time'], '2025-02-03T04:05:06.000Z');
      expect(json['level'], 'error');
      expect(json['message'], 'failed');
      expect(json['session'], session.value);
      expect(json['fields'], {
        'requestId': 'r1',
        'when': '2000-01-01 00:00:00.000Z',
      });
      expect(json['error'], 'Bad state: boom');
      expect(json['stackTrace'], isA<String>());
    });

    test('leaves out what is empty', () {
      logger(LogLevel.debug, LogFormat.json).info('plain');
      final line =
          verify(() => sink.log(pkg.Level.info, captureAny<dynamic>()))
                  .captured
                  .single
              as String;
      final json = jsonDecode(line) as Map<String, dynamic>;
      expect(json.keys, containsAll(['time', 'level', 'message', 'session']));
      expect(json.containsKey('fields'), isFalse);
      expect(json.containsKey('error'), isFalse);
      expect(json.containsKey('stackTrace'), isFalse);
    });
  });

  test('nothing below the minimum level is written', () {
    logger(LogLevel.warning, LogFormat.json)
      ..debug('d')
      ..info('i')
      ..warning('w')
      ..error('e');
    verifyNever(() => sink.log(pkg.Level.debug, any<dynamic>()));
    verifyNever(() => sink.log(pkg.Level.info, any<dynamic>()));
    verify(() => sink.log(pkg.Level.warning, any<dynamic>())).called(1);
    verify(() => sink.log(pkg.Level.error, any<dynamic>())).called(1);
  });

  test('the JSON printer prints the line as it is', () {
    final event = pkg.LogEvent(pkg.Level.info, '{"a":1}');
    expect(JsonLinePrinter().log(event), ['{"a":1}']);
  });
}
