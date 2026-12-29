import 'package:app_core/app_core.dart';
import 'package:app_url/app_url.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart' show GetItHelper;
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';

class _FakeLauncher extends Fake
    with MockPlatformInterfaceMixin
    implements UrlLauncherPlatform {
  final launched = <String>[];
  final modes = <PreferredLaunchMode>[];
  bool opens = true;
  Exception? error;

  @override
  Future<bool> supportsMode(PreferredLaunchMode mode) async => true;

  @override
  Future<bool> supportsCloseForMode(PreferredLaunchMode mode) async => true;

  @override
  Future<bool> launchUrl(String url, LaunchOptions options) async {
    if (error != null) throw error!;
    launched.add(url);
    modes.add(options.mode);
    return opens;
  }
}

T ok<T>(Either<ValueFailure<String>, T> v) => v.getOrElse((f) => fail('$f'));

void main() {
  late _FakeLauncher launcher;
  const service = UrlLauncherService();

  setUp(() {
    launcher = _FakeLauncher();
    UrlLauncherPlatform.instance = launcher;
  });

  group('EmailAddress', () {
    test('accepts ordinary addresses, trimmed', () {
      expect(
        ok(EmailAddress.create(' a.b+c@example.co.uk ')).value,
        'a.b+c@example.co.uk',
      );
    });

    test('rejects what is not an address', () {
      for (final bad in [
        '',
        'a',
        'a@b',
        'a@@b.com',
        'a b@c.com',
        '@c.com',
        'a@.com',
        'a@c..com',
        '${'a' * 250}@b.com',
      ]) {
        expect(EmailAddress.create(bad).isLeft(), isTrue, reason: bad);
      }
    });

    test('has value equality', () {
      expect(
        ok(EmailAddress.create('a@b.co')),
        ok(EmailAddress.create('a@b.co')),
      );
    });
  });

  group('PhoneNumber', () {
    test('removes separators and keeps a leading plus', () {
      expect(ok(PhoneNumber.create('+1 (415) 555-0100')).value, '+14155550100');
      expect(ok(PhoneNumber.create('020.7946.0000')).value, '02079460000');
    });

    test('3 to 15 digits only', () {
      for (final bad in [
        '',
        '12',
        '1' * 16,
        'abc',
        '12+34',
        '++123',
        '1;2;3',
      ]) {
        expect(PhoneNumber.create(bad).isLeft(), isTrue, reason: bad);
      }
      expect(PhoneNumber.create('123').isRight(), isTrue);
      expect(PhoneNumber.create('1' * 15).isRight(), isTrue);
    });
  });

  group('EmailText', () {
    test('is non-blank and bounded', () {
      expect(ok(EmailText.create('  hi  ')).value, 'hi');
      expect(EmailText.create('  ').isLeft(), isTrue);
      expect(EmailText.create('a' * 2000).isRight(), isTrue);
      expect(EmailText.create('a' * 2001).isLeft(), isTrue);
    });
  });

  group('UrlLauncherService', () {
    HttpUrl url(String u) => ok(HttpUrl.create(u));

    test('opens web links externally by default, or in the app', () async {
      expect(
        await service.openWebLink(url('https://example.com/a?b=1')),
        right<LaunchFailure, Unit>(unit),
      );
      await service.openWebLink(
        url('https://example.com'),
        mode: LinkMode.inApp,
      );
      expect(launcher.launched.first, 'https://example.com/a?b=1');
      expect(launcher.modes, [
        PreferredLaunchMode.externalApplication,
        PreferredLaunchMode.inAppBrowserView,
      ]);
    });

    test('composes an email, percent-encoding subject and body', () async {
      await service.composeEmail(
        ok(EmailAddress.create('help@example.com')),
        subject: Some(ok(EmailText.create('Hello & welcome'))),
        body: Some(ok(EmailText.create('Line one\nLine two'))),
      );
      expect(
        launcher.launched.single,
        'mailto:help@example.com?subject=Hello%20%26%20welcome'
        '&body=Line%20one%0ALine%20two',
      );
    });

    test('an email without subject or body has no query', () async {
      await service.composeEmail(ok(EmailAddress.create('a@b.co')));
      expect(launcher.launched.single, 'mailto:a@b.co');
      await service.composeEmail(
        ok(EmailAddress.create('a@b.co')),
        body: Some(ok(EmailText.create('x'))),
      );
      expect(launcher.launched.last, 'mailto:a@b.co?body=x');
    });

    test('dials a phone number', () async {
      await service.call(ok(PhoneNumber.create('+1 415 555 0100')));
      expect(launcher.launched.single, 'tel:+14155550100');
    });

    test('nothing to handle it is cannotOpen; errors are failed', () async {
      launcher.opens = false;
      expect(
        await service.call(ok(PhoneNumber.create('123'))),
        left<LaunchFailure, Unit>(const LaunchFailure.cannotOpen()),
      );
      launcher
        ..opens = true
        ..error = Exception('platform broke');
      expect(
        await service.openWebLink(url('https://example.com')),
        left<LaunchFailure, Unit>(const LaunchFailure.failed()),
      );
    });
  });

  test('opt-in registers the service', () async {
    initUrlPackage();
    final getIt = GetIt.asNewInstance();
    await AppUrlPackageModule().init(GetItHelper(getIt));
    expect(getIt<UrlService>(), isA<UrlLauncherService>());
    await getIt.reset();
  });
}
