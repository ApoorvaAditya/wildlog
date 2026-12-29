import 'dart:async';

import 'package:app_auth/app_auth.dart';
import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:test/test.dart';

AuthUser user([String id = 'u1']) => AuthUser(
  id: UserId.create(id).getOrElse((f) => fail('$f')),
  email: AuthEmail.create('a@b.co').toOption(),
  emailConfirmed: true,
);

void main() {
  group('AuthEmail', () {
    test('accepts ordinary addresses, trimmed', () {
      expect(
        AuthEmail.create(' a.b+c@example.co.uk ')
            .getOrElse((f) => fail('$f'))
            .value,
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
        expect(AuthEmail.create(bad).isLeft(), isTrue, reason: bad);
      }
    });
  });

  group('AuthPassword', () {
    test('is 8 to 128 characters, nothing else required', () {
      expect(AuthPassword.create('1234567').isLeft(), isTrue);
      expect(AuthPassword.create('12345678').isRight(), isTrue);
      expect(AuthPassword.create('pass word with spaces').isRight(), isTrue);
      expect(AuthPassword.create('a' * 128).isRight(), isTrue);
      expect(AuthPassword.create('a' * 129).isLeft(), isTrue);
    });

    test('counts characters, not bytes', () {
      expect(AuthPassword.create('😀' * 8).isRight(), isTrue);
      expect(AuthPassword.create('😀' * 7).isLeft(), isTrue);
    });

    test('never shows the text, in a failure or when printed', () {
      final failure = AuthPassword.create('short')
          .swap()
          .getOrElse((_) => fail('valid'));
      expect(failure.toString(), isNot(contains('short')));
      final password = AuthPassword.create('correct horse')
          .getOrElse((f) => fail('$f'));
      expect(password.toString(), isNot(contains('correct')));
      expect(password.value, 'correct horse');
    });
  });

  group('UserId', () {
    test('is 1 to 128 characters without whitespace', () {
      expect(UserId.create('a').isRight(), isTrue);
      expect(UserId.create('3f1c-uuid').isRight(), isTrue);
      expect(UserId.create('a' * 128).isRight(), isTrue);
      for (final bad in ['', 'a b', 'a\n', 'a' * 129]) {
        expect(UserId.create(bad).isLeft(), isTrue, reason: bad);
      }
    });
  });

  group('states and outcomes', () {
    test('compare by value', () {
      expect(AuthState.signedIn(user()), AuthState.signedIn(user()));
      expect(AuthState.signedIn(user()), isNot(AuthState.signedIn(user('u2'))));
      expect(const AuthState.signedOut(), const AuthState.signedOut());
      expect(
        AuthState.recoveringPassword(user()),
        isNot(AuthState.signedIn(user())),
      );
    });

    test('every state and failure is handled by an exhaustive switch', () {
      String name(AuthState s) => switch (s) {
        AuthSignedOut() => 'out',
        AuthSignedIn() => 'in',
        AuthRecoveringPassword() => 'recovering',
      };
      expect(name(AuthState.recoveringPassword(user())), 'recovering');

      String failure(AuthFailure f) => switch (f) {
        AuthInvalidCredentials() => 'credentials',
        AuthEmailNotConfirmed() => 'unconfirmed',
        AuthEmailAlreadyRegistered() => 'registered',
        AuthWeakPassword() => 'weak',
        AuthRateLimited() => 'rate',
        AuthUnavailable() => 'unavailable',
        AuthNotSignedIn() => 'notSignedIn',
        AuthCancelled() => 'cancelled',
        AuthFailed() => 'failed',
      };
      expect(failure(const AuthFailure.rateLimited()), 'rate');

      String outcome(SignUpOutcome o) => switch (o) {
        SignedInAfterSignUp() => 'in',
        ConfirmationRequired() => 'confirm',
      };
      expect(
        outcome(
          SignUpOutcome.confirmationRequired(
            AuthEmail.create('a@b.co').getOrElse((f) => fail('$f')),
          ),
        ),
        'confirm',
      );
    });

    test('providers are a closed set', () {
      expect(OAuthProvider.values, hasLength(5));
    });
  });

  group('adapters', () {
    late _FakeAuth auth;

    setUp(() {
      auth = _FakeAuth();
      addTearDown(auth.controller.close);
    });

    test('AuthSessionStatus mirrors the auth state', () {
      final status = AuthSessionStatus(auth);
      expect(status.state, const SessionState.signedOut());

      final seen = <SessionState>[];
      final sub = status.changes.listen(seen.add);
      addTearDown(sub.cancel);

      auth.current = AuthState.signedIn(user('u9'));
      expect(
        status.state,
        SessionState.signedIn(
          SessionUserId.create('u9').getOrElse((f) => fail('$f')),
        ),
      );
      auth.controller
        ..add(AuthState.signedIn(user('u9')))
        ..add(AuthState.recoveringPassword(user('u9')))
        ..add(const AuthState.signedOut());
      expect(seen, hasLength(3));
      expect(seen[0], seen[1], reason: 'recovering counts as signed in');
      expect(seen[2], const SessionState.signedOut());
    });

    group('AuthServiceTokenRefresher', () {
      AccessToken token(String v) =>
          AccessToken.create(v).getOrElse((f) => fail('$f'));

      test('returns the renewed token', () async {
        auth.token = Some(token('fresh'));
        final result = await AuthServiceTokenRefresher(auth).refresh();
        expect(result, right<TokenRefreshFailure, AccessToken>(token('fresh')));
      });

      test('a gone or refused session is rejected', () async {
        for (final failure in [
          const AuthFailure.notSignedIn(),
          const AuthFailure.invalidCredentials(),
        ]) {
          auth.refreshResult = left(failure);
          expect(
            await AuthServiceTokenRefresher(auth).refresh(),
            left<TokenRefreshFailure, AccessToken>(
              const TokenRefreshFailure.rejected(),
            ),
          );
        }
      });

      test('any other failure is temporary', () async {
        for (final failure in [
          const AuthFailure.unavailable(),
          const AuthFailure.rateLimited(),
          const AuthFailure.failed(),
          const AuthFailure.cancelled(),
          const AuthFailure.weakPassword(),
          const AuthFailure.emailNotConfirmed(),
          const AuthFailure.emailAlreadyRegistered(),
        ]) {
          auth.refreshResult = left(failure);
          expect(
            await AuthServiceTokenRefresher(auth).refresh(),
            left<TokenRefreshFailure, AccessToken>(
              const TokenRefreshFailure.unavailable(),
            ),
          );
        }
      });

      test('a refresh that leaves no token ends the session', () async {
        expect(
          await AuthServiceTokenRefresher(auth).refresh(),
          left<TokenRefreshFailure, AccessToken>(
            const TokenRefreshFailure.rejected(),
          ),
        );
      });
    });

    test('an expired session signs the user out', () async {
      SignOutSessionExpiryListener(auth).sessionExpired();
      await Future<void>.delayed(Duration.zero);
      expect(auth.signOuts, 1);
    });
  });

  test('an AuthService is also the AccessTokenProvider', () async {
    final AccessTokenProvider provider = _FakeAuth();
    expect(await provider.accessToken(), const None());
  });
}

class _FakeAuth implements AuthService {
  AuthState current = const AuthState.signedOut();
  final controller = StreamController<AuthState>.broadcast(sync: true);
  Option<AccessToken> token = const None();
  Either<AuthFailure, Unit> refreshResult = right(unit);
  int signOuts = 0;

  @override
  AuthState get state => current;

  @override
  Stream<AuthState> get states => controller.stream;

  @override
  Future<Option<AccessToken>> accessToken() async => token;

  @override
  Future<Either<AuthFailure, Unit>> refreshSession() async => refreshResult;

  @override
  Future<Either<AuthFailure, SignUpOutcome>> signUp(
    AuthEmail email,
    AuthPassword password,
  ) async => left(const AuthFailure.failed());

  @override
  Future<Either<AuthFailure, AuthUser>> signInWithPassword(
    AuthEmail email,
    AuthPassword password,
  ) async => left(const AuthFailure.failed());

  @override
  Future<Either<AuthFailure, Unit>> signInWithOAuth(
    OAuthProvider provider,
  ) async => left(const AuthFailure.failed());

  @override
  Future<Either<AuthFailure, Unit>> requestPasswordReset(
    AuthEmail email,
  ) async => left(const AuthFailure.failed());

  @override
  Future<Either<AuthFailure, Unit>> updatePassword(
    AuthPassword password,
  ) async => left(const AuthFailure.failed());

  @override
  Future<Either<AuthFailure, Unit>> signOut() async {
    signOuts++;
    return left(const AuthFailure.failed());
  }
}
