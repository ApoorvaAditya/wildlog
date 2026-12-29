import 'package:app_update/app_update.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart' show GetItHelper;
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upgrader/upgrader.dart';
import 'package:version/version.dart' as v;

AppVersion version(String text) =>
    AppVersion.create(text).getOrElse((f) => fail('$f'));

/// A store that answers with a fixed listing, or fails.
class _FakeStore extends UpgraderStore {
  new(this.info);

  UpgraderVersionInfo? info;

  @override
  Future<UpgraderVersionInfo> getVersionInfo({
    required UpgraderState state,
    required v.Version installedVersion,
    required String? country,
    required String? language,
  }) async => info ?? (throw StateError('store offline'));
}

UpgraderVersionInfo listing(String? storeVersion, {bool critical = false}) =>
    UpgraderVersionInfo(
      appStoreVersion: storeVersion == null
          ? null
          : v.Version.parse(storeVersion),
      isCriticalUpdate: critical,
      appStoreListingURL: 'https://store.example/app',
    );

Future<UpgraderUpdateChecker> checkerWith(
  UpgraderStore store, {
  String installedVersion = '1.0.0',
  String? minAppVersion,
}) {
  SharedPreferences.setMockInitialValues({});
  PackageInfo.setMockInitialValues(
    appName: 'App',
    packageName: 'com.example.app',
    version: installedVersion,
    buildNumber: '1',
    buildSignature: '',
  );
  return UpgraderUpdateChecker.startWith(
    Upgrader(
      storeController: UpgraderStoreController(
        onAndroid: () => store,
        oniOS: () => store,
        onMacOS: () => store,
        onLinux: () => store,
        onWindows: () => store,
        onWeb: () => store,
      ),
      minAppVersion: minAppVersion,
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('UpdatePolicy', () {
    test('snooze is 1 to 365 days, so it cannot nag', () {
      bool ok(Duration d) => UpdatePolicy.create(snooze: d).isRight();
      expect(ok(const Duration(hours: 23)), isFalse);
      expect(ok(Duration.zero), isFalse);
      expect(ok(const Duration(days: 1)), isTrue);
      expect(ok(const Duration(days: 365)), isTrue);
      expect(ok(const Duration(days: 366)), isFalse);
    });

    test('standard snoozes 3 days and forces nothing', () {
      expect(UpdatePolicy.standard.snooze, const Duration(days: 3));
      expect(UpdatePolicy.standard.minimumVersion, const None());
      expect(
        UpdatePolicy.create(),
        right<dynamic, UpdatePolicy>(UpdatePolicy.standard),
      );
    });

    test('keeps the minimum version', () {
      final policy = UpdatePolicy.create(minimumVersion: Some(version('2.0.0')))
          .getOrElse((f) => fail('$f'));
      expect(policy.minimumVersion, Some(version('2.0.0')));
    });
  });

  group('UpgraderUpdateChecker', () {
    test('a newer store version is an optional update', () async {
      final checker = await checkerWith(_FakeStore(listing('1.2.0')));
      expect(await checker.check(), UpdateStatus.available(version('1.2.0')));
    });

    test('the same version is up to date', () async {
      final checker = await checkerWith(_FakeStore(listing('1.0.0')));
      expect(await checker.check(), const UpdateStatus.upToDate());
    });

    test('below the minimum version, the update is required', () async {
      final checker = await checkerWith(
        _FakeStore(listing('1.2.0')),
        minAppVersion: '1.1.0',
      );
      expect(
        await checker.check(),
        UpdateStatus.required(Some(version('1.2.0'))),
      );
    });

    test('a critical store listing makes the update required', () async {
      final checker = await checkerWith(
        _FakeStore(listing('1.2.0', critical: true)),
      );
      expect(await checker.check(), isA<UpdateRequired>());
    });

    test('a store version we cannot read is unknown, never blocking', () async {
      final store = _FakeStore(
        UpgraderVersionInfo(appStoreVersion: v.Version.parse('1.2.0-beta.1')),
      );
      final checker = await checkerWith(store);
      expect(await checker.check(), const UpdateStatus.unknown());
    });

    test('a required update with an unreadable version keeps going', () async {
      final store = _FakeStore(
        UpgraderVersionInfo(
          appStoreVersion: v.Version.parse('1.2.0-beta.1'),
          isCriticalUpdate: true,
        ),
      );
      final checker = await checkerWith(store);
      expect(await checker.check(), const UpdateStatus.required(None()));
    });

    test('no listing, or a failing store, is unknown', () async {
      final store = _FakeStore(listing(null));
      final checker = await checkerWith(store);
      expect(await checker.check(), const UpdateStatus.unknown());

      store.info = null; // now every lookup throws
      expect(await checker.check(), const UpdateStatus.unknown());
    });

    test(
      'a store page that cannot be opened is a failure, not a throw',
      () async {
        final checker = await checkerWith(_FakeStore(listing('1.2.0')));
        // No url_launcher platform in a unit test.
        expect(
          await checker.openStore(),
          left<UpdateFailure, Unit>(const UpdateFailure.unavailable()),
        );
      },
    );

    test(
      'a listing without a store page has nothing to open: success',
      () async {
        final checker = await checkerWith(
          _FakeStore(
            UpgraderVersionInfo(
              appStoreVersion: v.Version.parse('1.2.0'),
              appStoreListingURL: '',
            ),
          ),
        );
        expect(await checker.openStore(), right<UpdateFailure, Unit>(unit));
      },
    );

    test('a store that fails during start still yields a checker', () async {
      final checker = await checkerWith(_FakeStore(null));
      expect(await checker.check(), const UpdateStatus.unknown());
    });

    test('an app that fails to initialise never throws', () async {
      final upgrader = Upgrader(
        storeController: UpgraderStoreController(
          onAndroid: () => throw StateError('no store'),
          oniOS: () => throw StateError('no store'),
        ),
      );
      SharedPreferences.setMockInitialValues({});
      PackageInfo.setMockInitialValues(
        appName: 'App',
        packageName: 'com.example.app',
        version: '1.0.0',
        buildNumber: '1',
        buildSignature: '',
      );
      final checker = await UpgraderUpdateChecker.startWith(upgrader);
      expect(await checker.check(), const UpdateStatus.unknown());
    });

    test('start builds an Upgrader from the policy, offline-safe', () async {
      SharedPreferences.setMockInitialValues({});
      PackageInfo.setMockInitialValues(
        appName: 'App',
        packageName: 'com.example.app',
        version: '1.0.0',
        buildNumber: '1',
        buildSignature: '',
      );
      final policy = UpdatePolicy.create(
        snooze: const Duration(days: 7),
        minimumVersion: Some(version('1.0.0')),
      ).getOrElse((f) => fail('$f'));
      final checker = await UpgraderUpdateChecker.start(policy);
      expect(
        checker.upgrader.state.durationUntilAlertAgain,
        const Duration(days: 7),
      );
      expect(checker.upgrader.minAppVersion, '1.0.0');
      // No store is reachable in tests: unknown, never an exception.
      expect(await checker.check(), isA<UpdateStatus>());
    });
  });

  group('UpdatePromptTexts', () {
    Either<dynamic, UpdatePromptTexts> make({
      String title = 'Update',
      String body = 'Version {version} is out',
      String update = 'Update now',
      String later = 'Later',
      String ignore = 'Ignore',
    }) => UpdatePromptTexts.create(
      title: title,
      body: body,
      updateLabel: update,
      laterLabel: later,
      ignoreLabel: ignore,
    );

    test('every text is non-blank and at most 300 characters', () {
      expect(make().isRight(), isTrue);
      expect(make(title: ' ').isLeft(), isTrue);
      expect(make(body: '').isLeft(), isTrue);
      expect(make(update: '\n').isLeft(), isTrue);
      expect(make(later: ' ').isLeft(), isTrue);
      expect(make(ignore: '').isLeft(), isTrue);
      expect(make(body: 'a' * 300).isRight(), isTrue);
      expect(make(body: 'a' * 301).isLeft(), isTrue);
    });

    test('trims, and fills in the version', () {
      final texts = UpdatePromptTexts.create(
        title: ' T ',
        body: ' v{version}! ',
        updateLabel: 'U',
        laterLabel: 'L',
        ignoreLabel: 'I',
      ).getOrElse((f) => fail('$f'));
      expect(texts.title, 'T');
      expect(texts.bodyFor('2.0.0'), 'v2.0.0!');
    });
  });

  group('AppUpdateGate', () {
    final texts = UpdatePromptTexts.create(
      title: 'Update available',
      body: 'Version {version} is ready.',
      updateLabel: 'Update now',
      laterLabel: 'Later',
      ignoreLabel: 'Ignore',
    ).getOrElse((f) => fail('$f'));

    Future<UpgraderUpdateChecker> started(
      WidgetTester tester,
      UpgraderStore store, {
      String? minAppVersion,
    }) async => (await tester.runAsync(
      () => checkerWith(store, minAppVersion: minAppVersion),
    ))!;

    Future<void> show(
      WidgetTester tester,
      UpgraderUpdateChecker checker, {
      GlobalKey<NavigatorState>? navigatorKey,
    }) async {
      await tester.pumpWidget(
        MaterialApp(
          navigatorKey: navigatorKey,
          builder: navigatorKey == null
              ? null
              : (context, app) => AppUpdateGate(
                  checker: checker,
                  texts: texts,
                  navigatorKey: navigatorKey,
                  child: app!,
                ),
          home: navigatorKey != null
              ? const Scaffold(body: Text('content'))
              : AppUpdateGate(
                  checker: checker,
                  texts: texts,
                  child: const Scaffold(body: Text('content')),
                ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
    }

    testWidgets('an optional update offers Update, Later and Ignore', (
      tester,
    ) async {
      final checker = await started(tester, _FakeStore(listing('1.2.0')));
      await show(tester, checker);
      expect(find.text('content'), findsOneWidget);
      expect(find.text('Update available'), findsOneWidget);
      expect(find.text('Version 1.2.0 is ready.'), findsOneWidget);
      expect(find.text('Update now'), findsOneWidget);
      expect(find.text('Later'), findsOneWidget);
      expect(find.text('Ignore'), findsOneWidget);
    });

    testWidgets('Later closes the prompt and snoozes it', (tester) async {
      final checker = await started(tester, _FakeStore(listing('1.2.0')));
      await show(tester, checker);
      await tester.tap(find.text('Later'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Update available'), findsNothing);
      expect(checker.upgrader.shouldDisplayUpgrade(), isFalse);
    });

    testWidgets('a new upgrader state re-evaluates and respects the snooze', (
      tester,
    ) async {
      final checker = await started(tester, _FakeStore(listing('1.2.0')));
      await show(tester, checker);
      await tester.tap(find.text('Later'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      checker.upgrader.updateStream();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Update available'), findsNothing);
    });

    testWidgets('Ignore closes the prompt for this version', (tester) async {
      final checker = await started(tester, _FakeStore(listing('1.2.0')));
      await show(tester, checker);
      await tester.tap(find.text('Ignore'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Update available'), findsNothing);
      expect(checker.upgrader.shouldDisplayUpgrade(), isFalse);
    });

    testWidgets('Update opens the store and keeps the prompt', (tester) async {
      final checker = await started(tester, _FakeStore(listing('1.2.0')));
      await show(tester, checker);
      await tester.tap(find.text('Update now'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Update available'), findsOneWidget);
    });

    testWidgets('a required update only offers Update and cannot be left', (
      tester,
    ) async {
      final checker = await started(
        tester,
        _FakeStore(listing('1.2.0')),
        minAppVersion: '1.1.0',
      );
      await show(tester, checker);
      expect(find.text('Update now'), findsOneWidget);
      expect(find.text('Later'), findsNothing);
      expect(find.text('Ignore'), findsNothing);

      await tester.binding.handlePopRoute(); // the system back gesture
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Update available'), findsOneWidget);
    });

    testWidgets('works above the Navigator through a navigator key', (
      tester,
    ) async {
      final checker = await started(tester, _FakeStore(listing('1.2.0')));
      await show(tester, checker, navigatorKey: GlobalKey<NavigatorState>());
      expect(find.text('Update available'), findsOneWidget);
    });

    testWidgets('no prompt when up to date', (tester) async {
      final checker = await started(tester, _FakeStore(listing('1.0.0')));
      await show(tester, checker);
      expect(find.text('content'), findsOneWidget);
      expect(find.text('Update available'), findsNothing);
    });

    testWidgets('no prompt when the store is unknown', (tester) async {
      final checker = await started(tester, _FakeStore(null));
      await show(tester, checker);
      expect(find.text('content'), findsOneWidget);
      expect(find.text('Update available'), findsNothing);
    });
  });

  test('opt-in registers the checker and its interface alias', () async {
    SharedPreferences.setMockInitialValues({});
    PackageInfo.setMockInitialValues(
      appName: 'App',
      packageName: 'com.example.app',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
    );
    final getIt = GetIt.asNewInstance()
      ..registerSingleton<UpdatePolicy>(UpdatePolicy.standard);
    initUpdatePackage(); // the micro-package marker, kept for the generator
    await AppUpdatePackageModule().init(GetItHelper(getIt));
    expect(getIt<UpdateChecker>(), same(getIt<UpgraderUpdateChecker>()));
    await getIt.reset();
  });
}
