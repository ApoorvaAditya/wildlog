import 'dart:async';

import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:app_desktop_update/app_desktop_update.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:injectable/injectable.dart' show GetItHelper;
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';

SecureUrl url(String text) =>
    SecureUrl.create(text).getOrElse((f) => fail('$f'));

AppVersion version(String text) =>
    AppVersion.create(text).getOrElse((f) => fail('$f'));

AppInfo info(String v) => AppInfo.fromPlatform(
  appName: 'App',
  packageName: 'com.example.app',
  version: v,
  buildNumber: '1',
);

String feed({
  String latest = '1.4.0',
  Object? minimum,
  Map<String, Object?>? downloads,
  Object? notes = 'Fixes.',
}) => jsonEncode({
  'latest': {
    'version': latest,
    'notes': notes,
    'downloads':
        downloads ??
        {
          'macos': 'https://example.com/app.dmg',
          'windows': 'https://example.com/app.msix',
          'linux': 'https://example.com/app.AppImage',
        },
  },
  'minimumVersion': ?minimum,
});

final class _Source implements UpdateFeedSource {
  new(this.result);

  Either<DesktopUpdateFailure, String> result;
  SecureUrl? asked;

  @override
  Future<Either<DesktopUpdateFailure, String>> fetch(SecureUrl url) async {
    asked = url;
    return result;
  }
}

final class _Opener implements DownloadOpener {
  SecureUrl? opened;

  @override
  Future<Either<DesktopUpdateFailure, Unit>> open(SecureUrl url) async {
    opened = url;
    return right(unit);
  }
}

final class _Launcher extends Fake
    with MockPlatformInterfaceMixin
    implements UrlLauncherPlatform {
  bool result = true;
  bool throws = false;
  Uri? last;

  @override
  Future<bool> supportsMode(PreferredLaunchMode mode) async => true;

  @override
  Future<bool> supportsCloseForMode(PreferredLaunchMode mode) async => true;

  @override
  Future<bool> launchUrl(String url, LaunchOptions options) async {
    last = Uri.parse(url);
    if (throws) throw StateError('no handler');
    return result;
  }
}

void main() {
  group('SecureUrl', () {
    test('accepts https only', () {
      expect(SecureUrl.create('https://example.com/a').isRight(), isTrue);
      for (final bad in [
        '',
        'http://example.com',
        'ftp://example.com',
        '/relative',
        'example.com',
        'https://',
      ]) {
        expect(SecureUrl.create(bad).isLeft(), isTrue, reason: bad);
      }
      expect(url('https://a.example').toString(), 'https://a.example');
      expect(url('https://a.example'), url('https://a.example'));
    });
  });

  group('DesktopPlatform', () {
    test('maps desktop targets and nothing else', () {
      expect(
        DesktopPlatform.fromTarget(TargetPlatform.macOS),
        const Some(DesktopPlatform.macos),
      );
      expect(
        DesktopPlatform.fromTarget(TargetPlatform.windows),
        const Some(DesktopPlatform.windows),
      );
      expect(
        DesktopPlatform.fromTarget(TargetPlatform.linux),
        const Some(DesktopPlatform.linux),
      );
      for (final mobile in [
        TargetPlatform.android,
        TargetPlatform.iOS,
        TargetPlatform.fuchsia,
      ]) {
        expect(DesktopPlatform.fromTarget(mobile), const None());
      }
    });
  });

  group('DesktopRelease', () {
    test('needs at least one download', () {
      expect(
        DesktopRelease.create(
          version: version('1.0.0'),
          downloads: const {},
        ).isLeft(),
        isTrue,
      );
      final release = DesktopRelease.create(
        version: version('1.0.0'),
        downloads: {DesktopPlatform.linux: url('https://a.example/x')},
      ).getOrElse((f) => fail('$f'));
      expect(release.notes, const None());
      expect(
        () =>
            release.downloads[DesktopPlatform.macos] = url('https://b.example'),
        throwsUnsupportedError,
      );
    });
  });

  group('parseUpdateFeed', () {
    UpdateFeed parsed(String body) =>
        parseUpdateFeed(body).getOrElse((f) => fail('$f'));

    test('reads the latest release and the minimum version', () {
      final result = parsed(feed(minimum: '1.2.0'));
      expect(result.latest.version, version('1.4.0'));
      expect(result.latest.notes, const Some('Fixes.'));
      expect(result.latest.downloads, hasLength(3));
      expect(result.minimumVersion, Some(version('1.2.0')));
    });

    test('notes are optional, and blank notes are none', () {
      expect(parsed(feed(notes: null)).latest.notes, const None());
      expect(parsed(feed(notes: '  ')).latest.notes, const None());
      expect(parsed(feed(notes: 7)).latest.notes, const None());
    });

    test('unknown platforms and insecure downloads are skipped', () {
      final result = parsed(
        feed(
          downloads: {
            'macos': 'http://example.com/insecure.dmg',
            'windows': 'https://example.com/app.msix',
            'amiga': 'https://example.com/app.adf',
            'linux': 7,
          },
        ),
      );
      expect(result.latest.downloads.keys, [DesktopPlatform.windows]);
    });

    test('anything that cannot be trusted is a bad feed', () {
      const bad = DesktopUpdateFailure.badFeed();
      for (final body in [
        '',
        'nope',
        '[]',
        '{}',
        '{"latest": 1}',
        '{"latest": {"version": 1}}',
        '{"latest": {"version": "1.x"}}',
        '{"latest": {"version": "1.0.0"}}',
        '{"latest": {"version": "1.0.0", "downloads": {"macos": "http://x.y"}}}',
        feed(minimum: 'abc'),
        feed(minimum: 3),
      ]) {
        expect(
          parseUpdateFeed(body),
          left<DesktopUpdateFailure, UpdateFeed>(bad),
          reason: body,
        );
      }
    });
  });

  group('HttpUpdateFeedSource', () {
    final feedUrl = url('https://example.com/feed.json');

    Future<Either<DesktopUpdateFailure, String>> fetch(
      http.Response Function(http.Request) respond, {
      Duration timeout = const Duration(seconds: 5),
    }) => HttpUpdateFeedSource(
      MockClient((request) async => respond(request)),
      timeout: timeout,
    ).fetch(feedUrl);

    test('returns the body of a 200', () async {
      expect(
        await fetch((r) => http.Response('{"a":1}', 200, request: r)),
        right<DesktopUpdateFailure, String>('{"a":1}'),
      );
    });

    test('anything but a 200 is unavailable', () async {
      expect(
        await fetch((r) => http.Response('', 503, request: r)),
        left<DesktopUpdateFailure, String>(
          const DesktopUpdateFailure.unavailable(),
        ),
      );
    });

    test('a huge response is a bad feed', () async {
      expect(
        await fetch(
          (r) => http.Response(
            'x' * (HttpUpdateFeedSource.maxBytes + 1),
            200,
            request: r,
          ),
        ),
        left<DesktopUpdateFailure, String>(
          const DesktopUpdateFailure.badFeed(),
        ),
      );
    });

    test('network errors and timeouts are unavailable, never thrown', () async {
      final failing = HttpUpdateFeedSource(
        MockClient((_) async => throw http.ClientException('offline')),
      );
      expect(
        await failing.fetch(feedUrl),
        left<DesktopUpdateFailure, String>(
          const DesktopUpdateFailure.unavailable(),
        ),
      );
      final slow = HttpUpdateFeedSource(
        MockClient((_) => Completer<http.Response>().future),
        timeout: const Duration(milliseconds: 10),
      );
      expect(
        await slow.fetch(feedUrl),
        left<DesktopUpdateFailure, String>(
          const DesktopUpdateFailure.unavailable(),
        ),
      );
    });
  });

  group('FeedDesktopUpdateChecker', () {
    final feedUrl = url('https://example.com/feed.json');

    FeedDesktopUpdateChecker checker({
      required String installed,
      required String body,
      Option<DesktopPlatform> platform = const Some(DesktopPlatform.macos),
      _Opener? opener,
      _Source? source,
    }) => FeedDesktopUpdateChecker(
      feedUrl,
      platform,
      info(installed),
      source ?? _Source(right(body)),
      opener ?? _Opener(),
    );

    Future<DesktopUpdateStatus> status(FeedDesktopUpdateChecker c) async =>
        (await c.check()).getOrElse((f) => fail('$f'));

    test(
      'up to date when the installed version is the latest or newer',
      () async {
        for (final installed in ['1.4.0', '2.0.0']) {
          expect(
            await status(checker(installed: installed, body: feed())),
            const DesktopUpdateStatus.upToDate(),
          );
        }
      },
    );

    test('an update is available for the installed platform', () async {
      final result = await status(checker(installed: '1.3.0', body: feed()));
      switch (result) {
        case DesktopUpdateAvailable(:final release, :final download):
          expect(release.version, version('1.4.0'));
          expect(download, url('https://example.com/app.dmg'));
        default:
          fail('expected an available update, got $result');
      }
    });

    test('below the minimum version the update is required', () async {
      final result = await status(
        checker(
          installed: '1.1.0',
          body: feed(minimum: '1.2.0'),
        ),
      );
      expect(result, isA<DesktopUpdateRequired>());
    });

    test('at the minimum version the update is only available', () async {
      final result = await status(
        checker(
          installed: '1.2.0',
          body: feed(minimum: '1.2.0'),
        ),
      );
      expect(result, isA<DesktopUpdateAvailable>());
    });

    test('asks the configured feed', () async {
      final source = _Source(right(feed()));
      await checker(installed: '1.0.0', body: '', source: source).check();
      expect(source.asked, feedUrl);
    });

    test('each failure is returned, not thrown', () async {
      expect(
        await checker(
          installed: '1.0.0',
          body: feed(),
          platform: const None(),
        ).check(),
        left<DesktopUpdateFailure, DesktopUpdateStatus>(
          const DesktopUpdateFailure.unsupportedPlatform(),
        ),
      );
      expect(
        await checker(installed: 'dev', body: feed()).check(),
        left<DesktopUpdateFailure, DesktopUpdateStatus>(
          const DesktopUpdateFailure.unknownInstalledVersion(),
        ),
      );
      expect(
        await checker(
          installed: '1.0.0',
          body: '',
          source: _Source(left(const DesktopUpdateFailure.unavailable())),
        ).check(),
        left<DesktopUpdateFailure, DesktopUpdateStatus>(
          const DesktopUpdateFailure.unavailable(),
        ),
      );
      expect(
        await checker(installed: '1.0.0', body: 'not json').check(),
        left<DesktopUpdateFailure, DesktopUpdateStatus>(
          const DesktopUpdateFailure.badFeed(),
        ),
      );
      expect(
        await checker(
          installed: '1.0.0',
          body: feed(downloads: {'windows': 'https://example.com/a.msix'}),
        ).check(),
        left<DesktopUpdateFailure, DesktopUpdateStatus>(
          const DesktopUpdateFailure.noBuildForPlatform(),
        ),
      );
    });

    test('opening a download goes through the opener', () async {
      final opener = _Opener();
      final c = checker(installed: '1.0.0', body: feed(), opener: opener);
      expect(
        await c.openDownload(url('https://example.com/app.dmg')),
        right<DesktopUpdateFailure, Unit>(unit),
      );
      expect(opener.opened, url('https://example.com/app.dmg'));
    });

    test('every failure and status is handled by an exhaustive switch', () {
      String failure(DesktopUpdateFailure f) => switch (f) {
        DesktopUpdateUnavailable() => 'unavailable',
        DesktopUpdateBadFeed() => 'bad',
        DesktopUpdateUnknownInstalled() => 'unknown',
        DesktopUpdateUnsupportedPlatform() => 'platform',
        DesktopUpdateNoBuild() => 'nobuild',
        DesktopUpdateCannotOpen() => 'open',
      };
      String state(DesktopUpdateStatus s) => switch (s) {
        DesktopUpToDate() => 'up',
        DesktopUpdateAvailable() => 'available',
        DesktopUpdateRequired() => 'required',
      };
      expect(failure(const DesktopUpdateFailure.cannotOpen()), 'open');
      expect(state(const DesktopUpdateStatus.upToDate()), 'up');
    });
  });

  group('UrlLauncherDownloadOpener', () {
    late _Launcher launcher;

    setUp(() {
      launcher = _Launcher();
      UrlLauncherPlatform.instance = launcher;
    });

    test('opens the page in the platform handler', () async {
      expect(
        await const UrlLauncherDownloadOpener().open(
          url('https://a.example/x'),
        ),
        right<DesktopUpdateFailure, Unit>(unit),
      );
      expect(launcher.last, Uri.parse('https://a.example/x'));
    });

    test('a refusal or an error is cannotOpen', () async {
      launcher.result = false;
      expect(
        await const UrlLauncherDownloadOpener().open(
          url('https://a.example/x'),
        ),
        left<DesktopUpdateFailure, Unit>(
          const DesktopUpdateFailure.cannotOpen(),
        ),
      );
      launcher.throws = true;
      expect(
        await const UrlLauncherDownloadOpener().open(
          url('https://a.example/x'),
        ),
        left<DesktopUpdateFailure, Unit>(
          const DesktopUpdateFailure.cannotOpen(),
        ),
      );
    });
  });

  test('opt-in registers the checker with the settings and app info', () async {
    final getIt = GetIt.asNewInstance()
      ..registerSingleton<AppInfo>(info('1.0.0'))
      ..registerSingleton<DesktopUpdateSettings>(
        DesktopUpdateSettings(feedUrl: url('https://example.com/feed.json')),
      );
    initDesktopUpdatePackage();
    await AppDesktopUpdatePackageModule().init(GetItHelper(getIt));
    expect(getIt<DesktopUpdateChecker>(), isA<FeedDesktopUpdateChecker>());
    expect(getIt<UpdateFeedSource>(), isA<HttpUpdateFeedSource>());
    expect(getIt<DownloadOpener>(), isA<UrlLauncherDownloadOpener>());
  });
}
