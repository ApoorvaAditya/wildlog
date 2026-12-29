import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:test/test.dart';

SessionUserId user([String id = 'u1']) =>
    SessionUserId.create(id).getOrElse((f) => fail('$f'));

AuthRoutePolicy policy({Set<String> publics = const {'/about'}}) =>
    AuthRoutePolicy.gated(
      signInLocation: '/sign-in',
      homeLocation: '/home',
      publicLocations: publics,
    ).getOrElse(() => fail('valid policy'));

void main() {
  group('SessionUserId', () {
    test('is 1 to 128 characters without whitespace', () {
      for (final good in ['a', 'user-1', 'a' * 128]) {
        expect(SessionUserId.create(good).isRight(), isTrue, reason: good);
      }
      for (final bad in ['', ' ', 'a b', 'a\n', 'a' * 129]) {
        expect(SessionUserId.create(bad).isLeft(), isTrue, reason: bad);
      }
      expect(user('x'), user('x'));
    });
  });

  group('safeInternalLocation', () {
    test('accepts locations inside the app', () {
      for (final good in ['/', '/home', '/a/b?x=1#f', '/counter']) {
        expect(safeInternalLocation(good), Some(good), reason: good);
      }
    });

    test('rejects anything that could leave the app', () {
      for (final bad in [
        null,
        '',
        'home',
        '//evil.com',
        'https://evil.com',
        'javascript:alert(1)',
        r'/\evil.com',
        '/a\nb',
      ]) {
        expect(safeInternalLocation(bad), const None(), reason: '$bad');
      }
    });
  });

  group('AuthRoutePolicy', () {
    const signedOut = SessionState.signedOut();
    final signedIn = SessionState.signedIn(user());

    test('open gates nothing', () {
      for (final state in [signedOut, signedIn]) {
        expect(
          AuthRoutePolicy.open.redirect(state, Uri.parse('/anything')),
          const None(),
        );
      }
    });

    test('a gated policy needs internal sign-in and home locations', () {
      for (final bad in ['', 'sign-in', '//evil.com', 'https://evil.com']) {
        expect(
          AuthRoutePolicy.gated(signInLocation: bad, homeLocation: '/home'),
          const None(),
          reason: 'sign-in $bad',
        );
        expect(
          AuthRoutePolicy.gated(signInLocation: '/sign-in', homeLocation: bad),
          const None(),
          reason: 'home $bad',
        );
      }
    });

    test(
      'signed out: public locations and sign-in stay, the rest go to sign-in',
      () {
        final p = policy();
        expect(p.redirect(signedOut, Uri.parse('/about')), const None());
        expect(p.redirect(signedOut, Uri.parse('/sign-in')), const None());
        expect(
          p.redirect(signedOut, Uri.parse('/settings?tab=2')),
          const Some('/sign-in?from=%2Fsettings%3Ftab%3D2'),
        );
      },
    );

    test('signed in: sign-in leads back to where they were going', () {
      final p = policy();
      expect(p.redirect(signedIn, Uri.parse('/settings')), const None());
      expect(
        p.redirect(signedIn, Uri.parse('/sign-in?from=%2Fsettings')),
        const Some('/settings'),
      );
      expect(p.redirect(signedIn, Uri.parse('/sign-in')), const Some('/home'));
    });

    test('an off-site `from` is ignored', () {
      final p = policy();
      for (final from in ['//evil.com', 'https://evil.com', r'/\evil.com']) {
        final location = Uri(path: '/sign-in', queryParameters: {'from': from});
        expect(
          p.redirect(signedIn, location),
          const Some('/home'),
          reason: from,
        );
      }
    });
  });
}
