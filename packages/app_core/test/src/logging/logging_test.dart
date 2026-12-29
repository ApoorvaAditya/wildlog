import 'package:app_core/app_core.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

class _MockLogger extends Mock implements AppLogger;

void main() {
  const scrubber = PiiScrubber();

  group('PiiScrubber.text', () {
    test('redacts emails, bearer tokens and JWTs', () {
      expect(
        scrubber.text('mail ann.lee+x@example.co.uk now'),
        'mail [email] now',
      );
      expect(
        scrubber.text('Authorization: Bearer abc.DEF-123_x='),
        'Authorization: Bearer [token]',
      );
      expect(
        scrubber.text('jwt eyJhbGciOi.eyJzdWIiOiIx.sig_-x end'),
        'jwt [jwt] end',
      );
    });

    test('redacts secret key/value pairs in text and URLs', () {
      expect(scrubber.text('password=hunter2&x=1'), 'password=[redacted]&x=1');
      expect(
        scrubber.text('{"api_key": "k-123"}'),
        '{"api_key": "[redacted]"}',
      );
      expect(
        scrubber.text('GET https://h/p?token=abc&page=2'),
        'GET https://h/p?token=[redacted]&page=2',
      );
      expect(
        scrubber.text('https://user:pw@host/x'),
        'https://[redacted]@host/x',
      );
    });

    test(
      'redacts card numbers that pass the Luhn check, not other numbers',
      () {
        expect(
          scrubber.text('card 4111 1111 1111 1111 ok'),
          'card [number] ok',
        );
        expect(scrubber.text('card 4111-1111-1111-1111'), 'card [number]');
        expect(scrubber.text('at 1700000000000 ms'), 'at 1700000000000 ms');
        expect(
          scrubber.text('order 12345678901234567890'),
          'order 12345678901234567890',
        );
      },
    );

    test('redacts international phone numbers and real IPv4 addresses', () {
      expect(scrubber.text('call +1 (415) 555-0100 now'), 'call [phone] now');
      expect(scrubber.text('from 192.168.0.1 to 8.8.8.8'), 'from [ip] to [ip]');
      expect(scrubber.text('version 999.1.1.1'), 'version 999.1.1.1');
    });

    test('leaves ordinary text alone', () {
      expect(scrubber.text('Loaded 3 posts in 42ms'), 'Loaded 3 posts in 42ms');
      expect(scrubber.text(''), '');
    });
  });

  group('PiiScrubber.fields', () {
    test('redacts by key, whatever the value', () {
      final out = scrubber.fields({
        'password': 'x',
        'Access-Token': 1,
        'user_email': 'a@b.co',
        'creditCard': null,
        'requestId': 'r-1',
        'count': 3,
        'ok': true,
        'none': null,
      });
      expect(out['password'], PiiScrubber.redacted);
      expect(out['Access-Token'], PiiScrubber.redacted);
      expect(out['user_email'], PiiScrubber.redacted);
      expect(out['creditCard'], PiiScrubber.redacted);
      expect(out['requestId'], 'r-1');
      expect(out['count'], 3);
      expect(out['ok'], true);
      expect(out['none'], isNull);
    });

    test('scrubs text, nested maps and lists, and other objects', () {
      final out = scrubber.fields({
        'note': 'mail a@b.co',
        'nested': {'secretKey': 's', 'who': 'x@y.io'},
        'list': ['a@b.co', 2],
        'object': Uri.parse('https://h/?token=abc'),
      });
      expect(out['note'], 'mail [email]');
      expect(out['nested'], {
        'secretKey': PiiScrubber.redacted,
        'who': '[email]',
      });
      expect(out['list'], ['[email]', 2]);
      expect(out['object'], 'https://h/?token=[redacted]');
    });

    test('very deep structures are cut off', () {
      Object? deep = 'leaf';
      for (var i = 0; i < 10; i++) {
        deep = {'k': deep};
      }
      expect(scrubber.fields({'a': deep}).toString(), contains('[truncated]'));
    });
  });

  test('PiiScrubber.error names the type and scrubs the text', () {
    expect(
      scrubber.error(StateError('bad a@b.co')),
      'StateError: Bad state: bad [email]',
    );
  });

  group('ScrubbingAppLogger', () {
    late _MockLogger inner;
    late ScrubbingAppLogger logger;

    setUp(() {
      inner = _MockLogger();
      logger = ScrubbingAppLogger(inner);
    });

    test('scrubs message and fields at every level', () {
      logger
        ..debug('d a@b.co', fields: {'token': 't'})
        ..info('i a@b.co');
      verify(() => inner.debug('d [email]', fields: {'token': '[redacted]'}))
          .called(1);
      verify(() => inner.info('i [email]', fields: {})).called(1);
    });

    test('replaces the error by a scrubbed one, keeping the stack trace', () {
      final stack = StackTrace.current;
      logger
        ..warning('w', error: StateError('x a@b.co'), stackTrace: stack)
        ..error('e', error: ArgumentError('y 8.8.8.8'), stackTrace: stack);
      final warned =
          verify(
                () => inner.warning(
                  'w',
                  error: captureAny(named: 'error'),
                  stackTrace: stack,
                  fields: {},
                ),
              ).captured.single
              as ScrubbedError;
      expect(warned.type, 'StateError');
      expect(warned.message, 'Bad state: x [email]');
      expect(warned.toString(), 'StateError: Bad state: x [email]');
      final failed =
          verify(
                () => inner.error(
                  'e',
                  error: captureAny(named: 'error'),
                  stackTrace: stack,
                  fields: {},
                ),
              ).captured.single
              as ScrubbedError;
      expect(failed.message, contains('[ip]'));
    });

    test('no error stays no error', () {
      logger.error('plain');
      verify(() => inner.error('plain', fields: {})).called(1);
    });
  });

  group('LogPolicy', () {
    test('every environment has a policy; production is the quietest', () {
      final dev = LogPolicy.forEnvironment(AppEnvironment.development);
      final staging = LogPolicy.forEnvironment(AppEnvironment.staging);
      final prod = LogPolicy.forEnvironment(AppEnvironment.production);
      expect(dev.minimumLevel, LogLevel.debug);
      expect(dev.format, LogFormat.readable);
      expect(staging.minimumLevel, LogLevel.info);
      expect(staging.format, LogFormat.json);
      expect(prod.minimumLevel, LogLevel.warning);
      expect(prod.format, LogFormat.json);
    });

    test('LogLevel orders from debug to error', () {
      expect(LogLevel.error.isAtLeast(LogLevel.warning), isTrue);
      expect(LogLevel.warning.isAtLeast(LogLevel.warning), isTrue);
      expect(LogLevel.info.isAtLeast(LogLevel.warning), isFalse);
    });
  });
}
