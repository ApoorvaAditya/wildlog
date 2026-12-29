import 'dart:ui';

import 'package:app_core/app_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/app/startup_error_app.dart';
import 'package:template/bootstrap.dart';
import 'package:template/config/app_config.dart';
import 'package:template/config/config_failure.dart';
import 'package:template/di/injection.dart';

class _MockLogger extends Mock implements AppLogger;

class _FakeBloc extends BlocBase<int> {
  new() : super(0);

  void fail(Object error) => addError(error, StackTrace.empty);
}

AppConfig _config() => AppConfig.parse(
  appEnv: 'development',
  apiBaseUrl: 'https://api.example.com',
  sentryDsn: '',
).getOrElse((f) => fail('$f'));

void main() {
  late FlutterExceptionHandler? flutterOnError;
  late bool Function(Object, StackTrace)? platformOnError;
  late BlocObserver observer;
  late ErrorWidgetBuilder errorWidgetBuilder;

  // bootstrap installs app-wide handlers; put the test framework's back.
  setUp(() {
    flutterOnError = FlutterError.onError;
    platformOnError = PlatformDispatcher.instance.onError;
    observer = Bloc.observer;
    errorWidgetBuilder = ErrorWidget.builder;
  });

  tearDown(() async {
    FlutterError.onError = flutterOnError;
    PlatformDispatcher.instance.onError = platformOnError;
    Bloc.observer = observer;
    ErrorWidget.builder = errorWidgetBuilder;
    await getIt.reset();
    FlutterNativeSplash.remove();
  });

  testWidgets('invalid configuration shows the startup error screen', (
    tester,
  ) async {
    var configured = false;
    await bootstrap(
      () => const SizedBox(),
      loadConfig: () => left(const ConfigFailure.missing('API_BASE_URL')),
      configure: (_) async => configured = true,
    );
    await tester.pump();

    expect(find.byType(StartupErrorApp), findsOneWidget);
    expect(configured, isFalse, reason: 'DI is never started with bad config');
  });

  testWidgets('a failing dependency setup shows the startup error screen', (
    tester,
  ) async {
    await bootstrap(
      () => const SizedBox(),
      loadConfig: () => right(_config()),
      configure: (_) async => throw StateError('boxes cannot open'),
    );
    await tester.pump();

    expect(find.byType(StartupErrorApp), findsOneWidget);
  });

  testWidgets('success runs the app and installs the error reporting', (
    tester,
  ) async {
    final logger = _MockLogger();
    await bootstrap(
      () => const Directionality(
        textDirection: TextDirection.ltr,
        child: Text('app'),
      ),
      loadConfig: () => right(_config()),
      configure: (_) async => getIt.registerSingleton<AppLogger>(logger),
    );
    await tester.pump();
    expect(find.text('app'), findsOneWidget);

    // The global handlers log instead of crashing.
    FlutterError.onError!(FlutterErrorDetails(exception: StateError('x')));
    expect(
      PlatformDispatcher.instance.onError!(StateError('y'), StackTrace.empty),
      isTrue,
    );

    // Bloc errors are reported through the injected logger.
    _FakeBloc().fail(StateError('z'));
    verify(
      () => logger.error(
        '_FakeBloc error',
        error: any(named: 'error'),
        stackTrace: any(named: 'stackTrace'),
      ),
    ).called(1);
  });
}
