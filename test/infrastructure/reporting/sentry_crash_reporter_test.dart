import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:template/infrastructure/reporting/sentry_crash_reporter.dart';

class _MockHub extends Mock implements Hub;

void main() {
  late _MockHub hub;
  late SentryCrashReporter reporter;

  setUpAll(() {
    registerFallbackValue(Breadcrumb());
    registerFallbackValue((Scope _) {});
  });

  setUp(() {
    hub = _MockHub();
    reporter = SentryCrashReporter.withHub(hub);
  });

  test('recordError captures the exception with the reason', () async {
    when(
      () => hub.captureException(
        any<dynamic>(),
        stackTrace: any<dynamic>(named: 'stackTrace'),
        message: any(named: 'message'),
      ),
    ).thenAnswer((_) async => const SentryId.empty());

    final error = StateError('boom');
    await reporter.recordError(error, StackTrace.empty, reason: 'why');

    final message =
        verify(
              () => hub.captureException(
                error,
                stackTrace: StackTrace.empty,
                message: captureAny(named: 'message'),
              ),
            ).captured.single
            as SentryMessage;
    expect(message.formatted, 'why');
  });

  test('addBreadcrumb forwards the message', () async {
    when(() => hub.addBreadcrumb(any())).thenAnswer((_) async {});
    await reporter.addBreadcrumb('step');
    final crumb =
        verify(() => hub.addBreadcrumb(captureAny())).captured.single
            as Breadcrumb;
    expect(crumb.message, 'step');
  });

  test('setUserId sets and clears the opaque user on the scope', () async {
    final scope = Scope(SentryOptions(dsn: 'https://k@example.com/1'));
    when(() => hub.configureScope(any())).thenAnswer((invocation) async {
      await (invocation.positionalArguments.first as ScopeCallback)(scope);
    });

    await reporter.setUserId(const Some('user-1'));
    expect(scope.user?.id, 'user-1');

    await reporter.setUserId(const None());
    expect(scope.user, isNull);
  });

  test('never throws when the SDK fails', () async {
    when(
      () => hub.captureException(
        any<dynamic>(),
        stackTrace: any<dynamic>(named: 'stackTrace'),
        message: any(named: 'message'),
      ),
    ).thenThrow(Exception('sdk'));
    when(() => hub.addBreadcrumb(any())).thenThrow(Exception('sdk'));
    when(() => hub.configureScope(any())).thenThrow(Exception('sdk'));

    await expectLater(
      reporter.recordError(Exception('x'), null, reason: 'r'),
      completes,
    );
    await expectLater(reporter.addBreadcrumb('b'), completes);
    await expectLater(reporter.setUserId(const Some('u')), completes);
  });

  scrubTests();
}

void scrubTests() {
  const scrubber = PiiScrubber();

  test('scrubSentryEvent redacts the message, exceptions and breadcrumbs', () {
    final event = SentryEvent(
      message: SentryMessage('failed for a@b.co', template: 'for %s a@b.co'),
      exceptions: [
        SentryException(type: 'StateError', value: 'token=abc123'),
        SentryException(type: 'Other', value: null),
      ],
      breadcrumbs: [
        Breadcrumb(message: 'opened from 8.8.8.8', data: {'password': 'p'}),
      ],
    );

    final out = scrubSentryEvent(event, scrubber);

    expect(out.message?.formatted, 'failed for [email]');
    expect(out.message?.template, 'for %s [email]');
    expect(out.exceptions?.first.value, 'token=[redacted]');
    expect(out.exceptions?.last.value, isNull);
    expect(out.breadcrumbs?.single.message, 'opened from [ip]');
    expect(out.breadcrumbs?.single.data, {'password': '[redacted]'});
  });

  test('an event with nothing to scrub passes through', () {
    final event = SentryEvent();
    expect(scrubSentryEvent(event, scrubber), same(event));
    final crumb = Breadcrumb();
    expect(scrubSentryBreadcrumb(crumb, scrubber), same(crumb));
  });
}
