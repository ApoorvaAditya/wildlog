import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

/// [CrashReporter] backed by Sentry (sentry.io or a self-hosted instance).
///
/// Typestate: production code can only obtain one through [start], which
/// starts the SDK first, so a reporter talking to an uninitialised SDK
/// cannot exist.
final class SentryCrashReporter implements CrashReporter {
  const new _(this._hub);

  /// Wraps [hub] without starting the SDK. Tests only.
  @visibleForTesting
  const new withHub(Hub hub) : this._(hub);

  /// Starts the Sentry SDK and returns a reporter bound to it.
  ///
  /// Personal data is not sent and performance tracing is off; enable them
  /// deliberately per app.
  // coverage:ignore-start
  // Starts the native Sentry SDK, which needs a real platform; exercised by
  // running a build with SENTRY_DSN set, not by unit tests.
  static Future<SentryCrashReporter> start({
    required HttpUrl dsn,
    required AppEnvironment environment,
    required AppInfo appInfo,
  }) async {
    await SentryFlutter.init(
      (options) => options
        ..dsn = dsn.toString()
        ..environment = environment.name
        ..release = appInfo.release
        ..sendDefaultPii = false
        ..tracesSampleRate = 0
        // Sentry captures uncaught errors itself, bypassing `AppLogger`, so
        // everything it sends is scrubbed here as well.
        ..beforeSend = ((event, hint) =>
            scrubSentryEvent(event, const PiiScrubber()))
        ..beforeBreadcrumb = ((crumb, hint) => crumb == null
            ? null
            : scrubSentryBreadcrumb(crumb, const PiiScrubber())),
    );
    return SentryCrashReporter._(HubAdapter());
  }
  // coverage:ignore-end

  final Hub _hub;

  @override
  Future<void> recordError(
    Object error,
    StackTrace? stackTrace, {
    required String reason,
  }) async {
    try {
      await _hub.captureException(
        error,
        stackTrace: stackTrace,
        message: SentryMessage(reason),
      );
    } on Object {
      // Reporting must never take the app down.
    }
  }

  @override
  Future<void> addBreadcrumb(String message) async {
    try {
      await _hub.addBreadcrumb(Breadcrumb(message: message));
    } on Object {
      // Reporting must never take the app down.
    }
  }

  @override
  Future<void> setUserId(Option<String> userId) async {
    try {
      await _hub.configureScope(
        (scope) =>
            scope.setUser(userId.match(() => null, (id) => SentryUser(id: id))),
      );
    } on Object {
      // Reporting must never take the app down.
    }
  }
}

/// [event] with personal data removed from its message and exception texts,
/// and from its breadcrumbs. Used as Sentry's `beforeSend`.
SentryEvent scrubSentryEvent(SentryEvent event, PiiScrubber scrubber) {
  final message = event.message;
  if (message != null) {
    message.formatted = scrubber.text(message.formatted);
    message.template = message.template.let(scrubber.text);
  }
  for (final exception in event.exceptions ?? const <SentryException>[]) {
    exception.value = exception.value.let(scrubber.text);
  }
  for (final crumb in event.breadcrumbs ?? const <Breadcrumb>[]) {
    scrubSentryBreadcrumb(crumb, scrubber);
  }
  return event;
}

/// [crumb] with personal data removed from its message and data. Used as
/// Sentry's `beforeBreadcrumb`.
Breadcrumb scrubSentryBreadcrumb(Breadcrumb crumb, PiiScrubber scrubber) {
  crumb.message = crumb.message.let(scrubber.text);
  final data = crumb.data;
  if (data != null) {
    crumb.data = scrubber.fields(Map<String, Object?>.of(data));
  }
  return crumb;
}

extension on String? {
  String? let(String Function(String) transform) {
    final value = this;
    return value == null ? null : transform(value);
  }
}
