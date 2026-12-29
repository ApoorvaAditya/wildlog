import 'package:app_analytics/app_analytics.dart';
import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart' show GetItHelper;
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

class _MockLogger extends Mock implements AppLogger;

AnalyticsName name(String value) =>
    AnalyticsName.create(value).getOrElse((f) => fail('$f'));

AnalyticsValue text(String value) =>
    AnalyticsValue.text(value).getOrElse((f) => fail('$f'));

void main() {
  group('AnalyticsName', () {
    test('accepts snake_case identifiers', () {
      for (final ok in ['a', 'screen_view', 'x${'y' * 39}']) {
        expect(AnalyticsName.create(ok).isRight(), isTrue, reason: ok);
      }
    });

    test('rejects everything else', () {
      for (final bad in ['', 'Screen', '1a', 'a b', 'a-b', 'x${'y' * 40}']) {
        expect(AnalyticsName.create(bad).isLeft(), isTrue, reason: bad);
      }
    });

    test('has value equality', () {
      expect(name('a'), name('a'));
      expect(name('a').hashCode, name('a').hashCode);
      expect(name('a').toString(), contains('a'));
    });
  });

  group('AnalyticsValue', () {
    test('text is limited in length', () {
      expect(AnalyticsValue.text('x' * 100).isRight(), isTrue);
      expect(AnalyticsValue.text('x' * 101).isLeft(), isTrue);
    });

    test('numbers must be finite', () {
      expect(AnalyticsValue.number(1.5).isRight(), isTrue);
      expect(AnalyticsValue.number(double.nan).isLeft(), isTrue);
      expect(AnalyticsValue.number(double.infinity).isLeft(), isTrue);
    });

    test('values have value equality', () {
      expect(text('a'), text('a'));
      expect(text('a').hashCode, text('a').hashCode);
      expect(AnalyticsValue.number(1), AnalyticsValue.number(1));
      expect(
        AnalyticsValue.number(1).map((v) => v.hashCode),
        AnalyticsValue.number(1).map((v) => v.hashCode),
      );
      expect(
        AnalyticsValue.flag(value: true),
        AnalyticsValue.flag(value: true),
      );
      expect(
        AnalyticsValue.flag(value: true).hashCode,
        AnalyticsValue.flag(value: true).hashCode,
      );
      expect(text('a'), isNot(AnalyticsValue.flag(value: true)));
    });
  });

  group('AnalyticsEvent', () {
    test('allows up to 25 parameters', () {
      Map<AnalyticsName, AnalyticsValue> params(int n) => {
        for (var i = 0; i < n; i++) name('p$i'): text('v'),
      };
      expect(
        AnalyticsEvent.create(name('e'), parameters: params(25)).isRight(),
        isTrue,
      );
      expect(
        AnalyticsEvent.create(name('e'), parameters: params(26)).isLeft(),
        isTrue,
      );
    });

    test('parameters are copied and unmodifiable', () {
      final source = {name('a'): text('1')};
      final event = AnalyticsEvent.create(
        name('e'),
        parameters: source,
      ).getOrElse((f) => fail('$f'));
      source[name('b')] = text('2');
      expect(event.parameters, hasLength(1));
      expect(
        () => event.parameters[name('c')] = text('3'),
        throwsUnsupportedError,
      );
    });
  });

  group('AnalyticsUserId', () {
    test('accepts opaque ids', () {
      expect(AnalyticsUserId.create('u_123-abc').isRight(), isTrue);
    });

    test(
      'rejects emails, whitespace, empty and long ids without echoing them',
      () {
        for (final bad in ['a@b.com', 'two words', '', 'x' * 65]) {
          final result = AnalyticsUserId.create(bad);
          expect(result.isLeft(), isTrue, reason: bad);
          expect(result.getLeft().toString(), isNot(contains('a@b.com')));
        }
      },
    );

    test('never prints the id and has value equality', () {
      final id = AnalyticsUserId.create('secret_id')
          .getOrElse((f) => fail('$f'));
      expect('$id', isNot(contains('secret_id')));
      expect(id.value, 'secret_id');
      expect(
        id,
        AnalyticsUserId.create('secret_id').getOrElse((f) => fail('$f')),
      );
      expect(
        id.hashCode,
        AnalyticsUserId.create('secret_id')
            .getOrElse((f) => fail('$f'))
            .hashCode,
      );
    });
  });

  group('implementations', () {
    final event = AnalyticsEvent.create(
      name('purchase'),
      parameters: {
        name('plan'): text('pro'),
        name('amount'): AnalyticsValue.number(9.99)
            .getOrElse((f) => fail('$f')),
        name('trial'): AnalyticsValue.flag(value: false),
      },
    ).getOrElse((f) => fail('$f'));
    final userId = AnalyticsUserId.create('u1').getOrElse((f) => fail('$f'));

    test('NoOpAnalytics accepts everything and does nothing', () async {
      const service = NoOpAnalytics();
      await expectLater(service.track(event), completes);
      await expectLater(service.setUserId(Some(userId)), completes);
    });

    test('LoggingAnalytics logs events without user identifiers', () async {
      final logger = _MockLogger();
      final service = LoggingAnalytics(logger);
      await service.track(event);
      await service.setUserId(Some(userId));
      await service.setUserId(const None());

      verify(
        () => logger.debug(
          'analytics: purchase(plan="pro", amount=9.99, trial=false)',
        ),
      ).called(1);
      verify(() => logger.debug('analytics: user set')).called(1);
      verify(() => logger.debug('analytics: user cleared')).called(1);
    });
  });

  group('opt-in module', () {
    Future<GetIt> register(String environment, {AppLogger? logger}) async {
      final getIt = GetIt.asNewInstance();
      if (logger != null) getIt.registerSingleton<AppLogger>(logger);
      initAnalyticsPackage();
      await AppAnalyticsPackageModule().init(GetItHelper(getIt, environment));
      return getIt;
    }

    test('development registers the logging implementation', () async {
      final getIt = await register('development', logger: _MockLogger());
      expect(getIt<AnalyticsService>(), isA<LoggingAnalytics>());
    });

    test('staging and production register the no-op implementation', () async {
      for (final env in ['staging', 'production']) {
        final getIt = await register(env);
        expect(getIt<AnalyticsService>(), isA<NoOpAnalytics>(), reason: env);
      }
    });
  });
}
