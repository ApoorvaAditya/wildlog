import 'dart:async';
import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:app_deep_links/app_deep_links.dart';
import 'package:app_links_platform_interface/app_links_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart' show GetItHelper;
import 'package:mocktail/mocktail.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class _MockLogger extends Mock implements AppLogger;

class _FakePlatform extends AppLinksPlatform with MockPlatformInterfaceMixin {
  final controller = StreamController<Uri>.broadcast();
  Uri? initial;
  Exception? initialError;

  @override
  Future<Uri?> getInitialLink() async {
    if (initialError != null) throw initialError!;
    return initial;
  }

  @override
  Stream<Uri> get uriLinkStream => controller.stream;
}

DeepLinkPolicy policy({
  Set<String> schemes = const {'myapp'},
  Set<String> hosts = const {'example.com'},
}) => DeepLinkPolicy.create(
  schemes: schemes,
  hosts: hosts,
).getOrElse((f) => fail('$f'));

String? locationOf(String uri, [DeepLinkPolicy? p]) => DeepLink.fromUri(
  Uri.parse(uri),
  p ?? policy(),
).map((l) => l.location).toNullable();

void main() {
  group('DeepLinkPolicy', () {
    test('needs at least a scheme or a host', () {
      expect(DeepLinkPolicy.create().isLeft(), isTrue);
      expect(DeepLinkPolicy.create(schemes: {'myapp'}).isRight(), isTrue);
      expect(DeepLinkPolicy.create(hosts: {'example.com'}).isRight(), isTrue);
    });

    test('schemes are lowercase and never a web or script scheme', () {
      for (final bad in [
        'MyApp',
        'a',
        '1app',
        'my app',
        ...DeepLinkPolicy.reservedSchemes,
      ]) {
        expect(
          DeepLinkPolicy.create(schemes: {bad}).isLeft(),
          isTrue,
          reason: bad,
        );
      }
    });

    test('hosts are lowercase domain names', () {
      for (final bad in [
        'Example.com',
        'localhost',
        'a..com',
        'ex ample.com',
        'https://example.com',
        'example.com/path',
        '-a.com',
      ]) {
        expect(
          DeepLinkPolicy.create(hosts: {bad}).isLeft(),
          isTrue,
          reason: bad,
        );
      }
      expect(
        DeepLinkPolicy.create(hosts: {'a-b.example.co.uk'}).isRight(),
        isTrue,
      );
    });

    test('is unmodifiable and compares by value', () {
      final a = policy();
      expect(() => a.hosts.add('evil.com'), throwsUnsupportedError);
      expect(a, policy());
    });
  });

  group('DeepLink.fromUri', () {
    test('accepts https links on allowed hosts', () {
      expect(
        locationOf('https://example.com/posts/42?ref=mail#frag'),
        '/posts/42?ref=mail',
      );
      expect(locationOf('https://EXAMPLE.com/'), '/');
      expect(locationOf('https://example.com'), '/');
      expect(locationOf('https://example.com:443/a'), '/a');
    });

    test('accepts custom scheme links (the host is the first segment)', () {
      expect(locationOf('myapp://posts/42'), '/posts/42');
      expect(locationOf('MYAPP://settings?tab=1'), '/settings?tab=1');
      expect(locationOf('myapp:///posts'), '/posts');
    });

    test('rejects other hosts, schemes, ports and credentials', () {
      for (final bad in [
        'https://evil.com/posts',
        'https://example.com.evil.com/',
        'http://example.com/posts',
        'https://example.com:8443/a',
        'https://user:pw@example.com/a',
        'other://posts/1',
        'javascript:alert(1)',
        'file:///etc/passwd',
      ]) {
        expect(locationOf(bad), isNull, reason: bad);
      }
      expect(locationOf('https://example.com/a', policy(hosts: {})), isNull);
      expect(locationOf('myapp://a', policy(schemes: {})), isNull);
    });

    test('rejects an encoded slash inside a segment', () {
      for (final bad in [
        'https://example.com/a%2Fb',
        'https://example.com/a%2fb/c',
      ]) {
        expect(locationOf(bad), isNull, reason: bad);
      }
    });

    test('literal dot segments are already resolved by Uri, never kept', () {
      expect(locationOf('https://example.com/a/../b'), '/b');
      expect(locationOf('https://example.com/./a'), '/a');
      expect(locationOf('myapp://posts/../x'), isNot(contains('..')));
      // Encoded dots are resolved the same way.
      expect(locationOf('https://example.com/a/%2e%2e/b'), '/b');
      expect(locationOf('https://example.com/%2E%2E'), isNot(contains('..')));
    });

    test('never produces a protocol-relative location', () {
      expect(locationOf('https://example.com//evil.com'), isNull);
      final custom = locationOf('myapp:////evil.com');
      expect(custom == null || !custom.startsWith('//'), isTrue);
    });

    test('is bounded at 2048 characters', () {
      expect(locationOf('https://example.com/${'a' * 2047}'), hasLength(2048));
      expect(locationOf('https://example.com/${'a' * 2048}'), isNull);
    });

    test('has value equality', () {
      expect(
        DeepLink.fromUri(Uri.parse('https://example.com/a'), policy()),
        DeepLink.fromUri(Uri.parse('myapp://a'), policy()),
      );
    });
  });

  group('AppLinksDeepLinkService', () {
    // AppLinks is a singleton that keeps its first stream source, so one
    // platform fake serves every test; each test resets what it feeds.
    final platform = _FakePlatform();
    late _MockLogger logger;

    setUpAll(() => AppLinksPlatform.instance = platform);

    setUp(() {
      platform
        ..initial = null
        ..initialError = null;
      logger = _MockLogger();
    });

    test('no launching link', () async {
      final service = await AppLinksDeepLinkService.start(policy(), logger);
      expect(service.initial, const None());
    });

    test('an allowed launching link is the initial link', () async {
      platform.initial = Uri.parse('https://example.com/posts/1');
      final service = await AppLinksDeepLinkService.start(policy(), logger);
      expect(service.initial.map((l) => l.location), const Some('/posts/1'));
    });

    test(
      'a disallowed launching link is dropped and logged without its address',
      () async {
        platform.initial = Uri.parse('https://evil.com/?token=secret');
        final service = await AppLinksDeepLinkService.start(policy(), logger);
        expect(service.initial, const None());
        final captured = verify(() => logger.warning(captureAny())).captured;
        expect(captured.single, isNot(contains('secret')));
        expect(captured.single, isNot(contains('evil')));
      },
    );

    test('an unreadable launching link is logged, not thrown', () async {
      platform.initialError = Exception('native');
      final service = await AppLinksDeepLinkService.start(policy(), logger);
      expect(service.initial, const None());
      verify(
        () => logger.error(
          any(),
          error: any(named: 'error'),
          stackTrace: any(named: 'stackTrace'),
        ),
      ).called(1);
    });

    test('only allowed links come through the stream', () async {
      final service = await AppLinksDeepLinkService.start(policy(), logger);
      final seen = <String>[];
      final sub = service.links.listen((l) => seen.add(l.location));
      platform.controller
        ..add(Uri.parse('https://example.com/a'))
        ..add(Uri.parse('https://evil.com/b'))
        ..add(Uri.parse('myapp://c'));
      await Future<void>.delayed(Duration.zero);
      expect(seen, ['/a', '/c']);
      await sub.cancel();
    });

    test('a replay of the launching link is not delivered twice', () async {
      platform.initial = Uri.parse('https://example.com/start');
      final service = await AppLinksDeepLinkService.start(policy(), logger);
      final seen = <String>[];
      final sub = service.links.listen((l) => seen.add(l.location));
      platform.controller
        ..add(Uri.parse('https://example.com/start'))
        ..add(Uri.parse('https://example.com/start'));
      await Future<void>.delayed(Duration.zero);
      // The first event is the replay; a later identical link is a new tap.
      expect(seen, ['/start']);
      await sub.cancel();
    });

    test('stream errors are logged and do not end the stream', () async {
      final service = await AppLinksDeepLinkService.start(policy(), logger);
      final seen = <String>[];
      final sub = service.links.listen((l) => seen.add(l.location));
      platform.controller
        ..addError(Exception('native'))
        ..add(Uri.parse('myapp://ok'));
      await Future<void>.delayed(Duration.zero);
      expect(seen, ['/ok']);
      verify(
        () => logger.error(
          any(),
          error: any(named: 'error'),
          stackTrace: any(named: 'stackTrace'),
        ),
      ).called(1);
      await sub.cancel();
    });
  });

  group('link files', () {
    final fingerprint = List.filled(32, 'ab').join(':');

    AppleAppId app([
      String team = 'ABCDE12345',
      String bundle = 'com.example.app',
    ]) => AppleAppId.create(team, bundle).getOrElse((f) => fail('$f'));
    LinkPath path(String p) => LinkPath.create(p).getOrElse((f) => fail('$f'));

    test('Apple app ids: 10-character uppercase team id, dotted bundle id', () {
      expect(
        AppleAppId.create('ABCDE12345', 'com.example.app').isRight(),
        isTrue,
      );
      for (final team in [
        'abcde12345',
        'ABCDE1234',
        'ABCDE123456',
        'ABCDE-2345',
      ]) {
        expect(
          AppleAppId.create(team, 'com.example.app').isLeft(),
          isTrue,
          reason: team,
        );
      }
      for (final bundle in [
        'app',
        'com..app',
        'com.exa mple',
        'com.${'a' * 160}',
      ]) {
        expect(
          AppleAppId.create('ABCDE12345', bundle).isLeft(),
          isTrue,
          reason: bundle,
        );
      }
      expect(app().value, 'ABCDE12345.com.example.app');
    });

    test('link paths start with / and allow * wildcards', () {
      for (final good in ['/', '/posts/*', '/a-b_c.d~e%20f']) {
        expect(LinkPath.create(good).isRight(), isTrue, reason: good);
      }
      for (final bad in [
        '',
        'posts',
        '/a b',
        '/a?x=1',
        '/a#b',
        '/${'a' * 200}',
      ]) {
        expect(LinkPath.create(bad).isLeft(), isTrue, reason: bad);
      }
    });

    test('fingerprints are 32 colon-separated hex bytes, uppercased', () {
      expect(
        CertFingerprint.create(' $fingerprint ')
            .getOrElse((f) => fail('$f'))
            .value,
        fingerprint.toUpperCase(),
      );
      for (final bad in [
        '',
        'AB:CD',
        fingerprint.replaceAll(':', ''),
        '$fingerprint:AB',
        'ZZ:${fingerprint.substring(3)}',
      ]) {
        expect(CertFingerprint.create(bad).isLeft(), isTrue, reason: bad);
      }
    });

    test('Android package names are lowercase dotted segments', () {
      expect(AndroidPackageName.create('com.example.app_1').isRight(), isTrue);
      for (final bad in [
        'app',
        'Com.example',
        '1com.example',
        'com..x',
        'com.ex-ample',
      ]) {
        expect(AndroidPackageName.create(bad).isLeft(), isTrue, reason: bad);
      }
    });

    test('the Apple association file has the app ids and path components', () {
      final json = jsonDecode(
        appleSiteAssociation(
          apps: NonEmptyList.fromList([
            app(),
            app('ZZZZZ99999', 'com.example.app.dev'),
          ]).getOrElse(() => fail('empty')),
          paths: NonEmptyList.fromList([path('/posts/*'), path('/settings')])
              .getOrElse(() => fail('empty')),
        ),
      ) as Map<String, dynamic>;
      expect(json, {
        'applinks': {
          'details': [
            {
              'appIDs': [
                'ABCDE12345.com.example.app',
                'ZZZZZ99999.com.example.app.dev',
              ],
              'components': [
                {'/': '/posts/*'},
                {'/': '/settings'},
              ],
            },
          ],
        },
      });
    });

    test('the Android asset links file has the package and fingerprints', () {
      final json = jsonDecode(
        androidAssetLinks(
          package: AndroidPackageName.create('com.example.app')
              .getOrElse((f) => fail('$f')),
          fingerprints: NonEmptyList.fromList([
            CertFingerprint.create(fingerprint).getOrElse((f) => fail('$f')),
          ]).getOrElse(() => fail('empty')),
        ),
      );
      expect(json, [
        {
          'relation': ['delegate_permission/common.handle_all_urls'],
          'target': {
            'namespace': 'android_app',
            'package_name': 'com.example.app',
            'sha256_cert_fingerprints': [fingerprint.toUpperCase()],
          },
        },
      ]);
    });
  });

  test('opt-in registers the service', () async {
    initDeepLinksPackage();
    final getIt = GetIt.asNewInstance()
      ..registerSingleton<AppLogger>(_MockLogger())
      ..registerSingleton<DeepLinkPolicy>(policy());
    await AppDeepLinksPackageModule().init(GetItHelper(getIt));
    expect(getIt<DeepLinkService>(), isA<AppLinksDeepLinkService>());
    await getIt.reset();
  });
}
