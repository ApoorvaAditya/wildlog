import 'dart:convert';
import 'dart:io';

import 'package:app_auth/app_auth.dart';
import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:app_push/app_push.dart';
import 'package:app_supabase/app_supabase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:injectable/injectable.dart' show GetItHelper;
import 'package:mocktail/mocktail.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';

class _MockLogger extends Mock implements AppLogger;

class _Launcher extends Fake
    with MockPlatformInterfaceMixin
    implements UrlLauncherPlatform {
  final launched = <String>[];
  bool opens = true;
  bool throws = false;

  @override
  Future<bool> supportsMode(PreferredLaunchMode mode) async => true;

  @override
  Future<bool> supportsCloseForMode(PreferredLaunchMode mode) async => true;

  @override
  Future<bool> launchUrl(String url, LaunchOptions options) async {
    if (throws) throw StateError('no browser');
    launched.add(url);
    return opens;
  }
}

class _MemoryGotrueStorage extends sb.GotrueAsyncStorage {
  final data = <String, String>{};

  @override
  Future<String?> getItem({required String key}) async => data[key];

  @override
  Future<void> removeItem({required String key}) async => data.remove(key);

  @override
  Future<void> setItem({required String key, required String value}) async =>
      data[key] = value;
}

String _jwt(Map<String, Object?> claims) {
  String part(Object o) =>
      base64Url.encode(utf8.encode(jsonEncode(o))).replaceAll('=', '');
  return '${part({'alg': 'HS256', 'typ': 'JWT'})}.${part(claims)}.sig';
}

final String _anonKey = _jwt({'role': 'anon', 'iss': 'supabase'});

Map<String, Object?> _userJson({
  String id = 'user-1',
  String email = 'a@b.co',
  bool confirmed = true,
  List<Object?> identities = const [
    {
      'id': 'i',
      'user_id': 'user-1',
      'identity_data': <String, Object?>{},
      'provider': 'email',
    },
  ],
}) => {
  'id': id,
  'aud': 'authenticated',
  'email': email,
  if (confirmed) 'email_confirmed_at': '2025-01-01T00:00:00Z',
  'created_at': '2025-01-01T00:00:00Z',
  'app_metadata': <String, Object?>{},
  'user_metadata': <String, Object?>{},
  'identities': identities,
};

Map<String, Object?> _sessionJson({
  String id = 'user-1',
  Duration lifetime = const Duration(hours: 1),
  String refresh = 'refresh-1',
}) {
  final exp = DateTime.now().add(lifetime).millisecondsSinceEpoch ~/ 1000;
  return {
    'access_token': _jwt({'exp': exp, 'sub': id, 'role': 'authenticated'}),
    'token_type': 'bearer',
    'expires_in': lifetime.inSeconds,
    'expires_at': exp,
    'refresh_token': refresh,
    'user': _userJson(id: id),
  };
}

http.Response _json(int status, Object body) => http.Response(
  jsonEncode(body),
  status,
  headers: {'content-type': 'application/json'},
);

AuthEmail email([String e = 'a@b.co']) =>
    AuthEmail.create(e).getOrElse((f) => fail('$f'));

AuthPassword password([String p = 'correct horse']) =>
    AuthPassword.create(p).getOrElse((f) => fail('$f'));

SupabaseConfig config({Option<String> redirect = const None()}) =>
    SupabaseConfig.create(
      url: 'https://abc.supabase.co',
      publishableKey: _anonKey,
      authRedirect: redirect,
    ).getOrElse((f) => fail('$f'));

void main() {
  // Supabase.initialize touches the Flutter bindings.
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SupabaseConfig', () {
    Either<ValueFailure<String>, SupabaseConfig> make({
      String url = 'https://abc.supabase.co',
      String? key,
      Option<String> redirect = const None(),
    }) => SupabaseConfig.create(
      url: url,
      publishableKey: key ?? _anonKey,
      authRedirect: redirect,
    );

    test('accepts an https project and an anon or publishable key', () {
      expect(make().isRight(), isTrue);
      expect(make(key: 'sb_publishable_abc123').isRight(), isTrue);
      expect(
        make(redirect: const Some('myapp://auth-callback')).isRight(),
        isTrue,
      );
    });

    test('allows plain http only for a local stack', () {
      for (final ok in [
        'http://localhost:54321',
        'http://127.0.0.1:54321',
        'http://10.0.2.2:54321',
        'http://192.168.1.20:54321',
      ]) {
        expect(make(url: ok).isRight(), isTrue, reason: ok);
      }
      for (final bad in [
        'http://abc.supabase.co',
        'http://example.com',
        'abc.supabase.co',
        'ftp://abc.supabase.co',
        '',
      ]) {
        expect(make(url: bad).isLeft(), isTrue, reason: bad);
      }
    });

    test('a secret key can never be configured', () {
      final serviceRole = _jwt({'role': 'service_role'});
      for (final key in [
        serviceRole,
        'sb_secret_abc123',
        '',
        '   ',
        'not a key',
        'a.b.c',
        '${_anonKey}x.y',
        _jwt({'role': 'authenticated'}),
        _jwt({'no': 'role'}),
      ]) {
        expect(make(key: key).isLeft(), isTrue, reason: key);
      }
    });

    test('the failure never echoes the key', () {
      final failure = make(key: 'sb_secret_topsecret')
          .swap()
          .getOrElse((_) => fail('valid'));
      expect(failure.toString(), isNot(contains('topsecret')));
    });

    test('the redirect must be an absolute URI with a scheme', () {
      for (final bad in ['auth-callback', '/path', '']) {
        expect(make(redirect: Some(bad)).isLeft(), isTrue, reason: bad);
      }
    });

    test('toString hides the key', () {
      expect(config().toString(), isNot(contains(_anonKey)));
      expect(config().toString(), contains('abc.supabase.co'));
    });
  });

  group('secure session storage', () {
    late FakeStorage secure;

    setUp(() => secure = FakeStorage());

    test('persists, reads and removes the session', () async {
      final storage = SecureSessionStorage(secure);
      await storage.initialize();
      expect(await storage.hasAccessToken(), isFalse);
      await storage.persistSession('{"session":1}');
      expect(await storage.hasAccessToken(), isTrue);
      expect(await storage.accessToken(), '{"session":1}');
      expect(secure.data.keys, [SecureSessionStorage.key]);
      await storage.removePersistedSession();
      expect(await storage.accessToken(), isNull);
    });

    test('a failing keychain reads as no session and never throws', () async {
      final storage = SecureSessionStorage(secure);
      secure.failAll(const Some(StorageFailure.unavailable()));
      expect(await storage.accessToken(), isNull);
      expect(await storage.hasAccessToken(), isFalse);
      await storage.persistSession('x');
      await storage.removePersistedSession();
    });

    test('the sign-in flow values are kept under a prefix', () async {
      final storage = SecureGotrueStorage(secure);
      await storage.setItem(key: 'verifier', value: 'v');
      expect(secure.data, {'supabase/verifier': 'v'});
      expect(await storage.getItem(key: 'verifier'), 'v');
      await storage.removeItem(key: 'verifier');
      expect(await storage.getItem(key: 'verifier'), isNull);
    });

    test('a failing keychain never breaks the sign-in flow storage', () async {
      final storage = SecureGotrueStorage(secure);
      secure.failAll(const Some(StorageFailure.unavailable()));
      expect(await storage.getItem(key: 'a'), isNull);
      await storage.setItem(key: 'a', value: 'b');
      await storage.removeItem(key: 'a');
    });
  });

  group('SupabaseAuthService', () {
    late _MockLogger logger;
    late _Launcher launcher;
    late Future<http.Response> Function(http.Request) respond;
    late sb.GoTrueClient auth;
    late SupabaseAuthService service;
    final requests = <http.Request>[];

    Future<void> build({Option<String> redirect = const None()}) async {
      auth = sb.GoTrueClient(
        url: 'https://abc.supabase.co/auth/v1',
        headers: {'apikey': _anonKey},
        httpClient: MockClient((request) {
          requests.add(request);
          return respond(request);
        }),
        asyncStorage: _MemoryGotrueStorage(),
        autoRefreshToken: false,
      );
      service = await SupabaseAuthService.startWith(
        auth,
        config(redirect: redirect),
        logger,
      );
    }

    setUp(() async {
      logger = _MockLogger();
      launcher = _Launcher();
      UrlLauncherPlatform.instance = launcher;
      requests.clear();
      respond = (_) async => _json(500, {'message': 'unexpected'});
      await build();
    });

    tearDown(() async {
      await service.dispose();
      auth.dispose();
    });

    group('state', () {
      test('starts signed out with no saved session', () {
        expect(service.state, const AuthState.signedOut());
      });

      test('every Supabase event maps to the right state', () {
        final user = sb.User.fromJson(_userJson())!;
        UserId id() => UserId.create('user-1').getOrElse((f) => fail('$f'));
        for (final event in sb.AuthChangeEvent.values) {
          final state = SupabaseAuthService.stateFor(event, user);
          final expected = switch (event) {
            sb.AuthChangeEvent.signedOut ||
            // ignore: deprecated_member_use (a case of the enum; never emitted)
            sb.AuthChangeEvent.userDeleted => const AuthState.signedOut(),
            sb.AuthChangeEvent.passwordRecovery =>
              isA<AuthRecoveringPassword>(),
            _ => isA<AuthSignedIn>(),
          };
          expect(state, expected, reason: '$event');
        }
        expect(
          SupabaseAuthService.stateFor(sb.AuthChangeEvent.signedIn, user),
          isA<AuthSignedIn>().having((s) => s.user.id, 'id', id()),
        );
        expect(
          SupabaseAuthService.stateFor(sb.AuthChangeEvent.signedIn, null),
          const AuthState.signedOut(),
        );
      });

      test('a user with an unusable id counts as signed out', () {
        final user = sb.User.fromJson(_userJson(id: 'has space'))!;
        expect(
          SupabaseAuthService.stateFor(sb.AuthChangeEvent.signedIn, user),
          const AuthState.signedOut(),
        );
      });

      test('signing in and out is announced, a refresh is not', () async {
        final seen = <AuthState>[];
        service.states.listen(seen.add);
        respond = (_) async => _json(200, _sessionJson());
        await service.signInWithPassword(email(), password());
        await Future<void>.delayed(Duration.zero);
        expect(seen, [isA<AuthSignedIn>()]);
        expect(service.state, isA<AuthSignedIn>());

        respond = (_) async => _json(200, _sessionJson(refresh: 'refresh-2'));
        await auth.refreshSession();
        await Future<void>.delayed(Duration.zero);
        expect(seen, hasLength(1));

        respond = (_) async => http.Response('', 204);
        await service.signOut();
        await Future<void>.delayed(Duration.zero);
        expect(seen.last, const AuthState.signedOut());
      });
    });

    group('signing in', () {
      test('with the right credentials returns the user', () async {
        respond = (_) async => _json(200, _sessionJson());
        final result = await service.signInWithPassword(email(), password());
        final user = result.getOrElse((f) => fail('$f'));
        expect(user.id.value, 'user-1');
        expect(user.email.toNullable()?.value, 'a@b.co');
        expect(user.emailConfirmed, isTrue);
        final body = jsonDecode(requests.single.body) as Map<String, dynamic>;
        expect(body['email'], 'a@b.co');
        expect(requests.single.url.path, '/auth/v1/token');
      });

      test('maps what Supabase answers to failures', () async {
        Future<AuthFailure> failure(
          int status,
          Map<String, Object?> body,
        ) async {
          respond = (_) async => _json(status, body);
          return (await service.signInWithPassword(
            email(),
            password(),
          )).swap().getOrElse((_) => fail('should have failed'));
        }

        expect(
          await failure(400, {
            'error_code': 'invalid_credentials',
            'msg': 'Invalid login credentials',
          }),
          const AuthFailure.invalidCredentials(),
        );
        expect(
          await failure(400, {
            'error_code': 'email_not_confirmed',
            'msg': 'Email not confirmed',
          }),
          const AuthFailure.emailNotConfirmed(),
        );
        expect(
          await failure(429, {
            'error_code': 'over_request_rate_limit',
            'msg': 'slow down',
          }),
          const AuthFailure.rateLimited(),
        );
        expect(
          await failure(429, {'msg': 'too many'}),
          const AuthFailure.rateLimited(),
        );
        expect(
          await failure(400, {
            'error_code': 'session_expired',
            'msg': 'expired',
          }),
          const AuthFailure.notSignedIn(),
        );
        expect(
          await failure(400, {'error_code': 'something_new', 'msg': 'huh'}),
          const AuthFailure.failed(),
        );
        expect(
          await failure(400, {'msg': 'no code at all'}),
          const AuthFailure.failed(),
        );
      });

      test('no connection is unavailable', () async {
        respond = (_) async => throw const SocketException('offline');
        expect(
          await service.signInWithPassword(email(), password()),
          left<AuthFailure, AuthUser>(const AuthFailure.unavailable()),
        );
      });

      test('a response without a usable session is a failure', () async {
        respond = (_) async => _json(200, _sessionJson(id: 'has space'));
        expect(
          await service.signInWithPassword(email(), password()),
          left<AuthFailure, AuthUser>(const AuthFailure.failed()),
        );
      });

      test('an unexpected error is logged and reported as failed', () async {
        respond = (_) async => throw StateError('boom');
        final result = await service.signInWithPassword(email(), password());
        expect(result.isLeft(), isTrue);
      });
    });

    group('signing up', () {
      test('auto-confirmed accounts are signed in', () async {
        respond = (_) async => _json(200, _sessionJson());
        final result = await service.signUp(email(), password());
        expect(result.getOrElse((f) => fail('$f')), isA<SignedInAfterSignUp>());
      });

      test('with email confirmation on, asks the user to confirm', () async {
        respond = (_) async => _json(200, _userJson(confirmed: false));
        final result = await service.signUp(email(), password());
        expect(
          result.getOrElse((f) => fail('$f')),
          SignUpOutcome.confirmationRequired(email()),
        );
      });

      test('an address that already has an account is recognised', () async {
        respond = (_) async => _json(200, _userJson(identities: const []));
        expect(
          await service.signUp(email(), password()),
          left<AuthFailure, SignUpOutcome>(
            const AuthFailure.emailAlreadyRegistered(),
          ),
        );
      });

      test('explicit server codes are mapped too', () async {
        for (final (code, expected) in [
          ('user_already_exists', const AuthFailure.emailAlreadyRegistered()),
          ('email_exists', const AuthFailure.emailAlreadyRegistered()),
          ('weak_password', const AuthFailure.weakPassword()),
        ]) {
          respond = (_) async => _json(422, {'error_code': code, 'msg': code});
          expect(
            (await service.signUp(email(), password())).swap().toNullable(),
            expected,
            reason: code,
          );
        }
      });

      test('a rejected weak password is reported', () async {
        respond = (_) async => _json(422, {
          'error_code': 'weak_password',
          'msg': 'Password is known to be weak',
          'weak_password': {
            'reasons': ['pwned'],
          },
        });
        expect(
          await service.signUp(email(), password()),
          left<AuthFailure, SignUpOutcome>(const AuthFailure.weakPassword()),
        );
      });

      test('passes the redirect for the confirmation link', () async {
        await service.dispose();
        auth.dispose();
        await build(redirect: const Some('myapp://auth-callback'));
        respond = (_) async => _json(200, _userJson(confirmed: false));
        await service.signUp(email(), password());
        expect(
          requests.single.url.queryParameters['redirect_to'],
          'myapp://auth-callback',
        );
      });
    });

    group('social sign-in', () {
      test('opens the provider page', () async {
        expect(
          await service.signInWithOAuth(OAuthProvider.github),
          right<AuthFailure, Unit>(unit),
        );
        expect(launcher.launched.single, contains('provider=github'));
      });

      test('maps every provider', () async {
        for (final provider in OAuthProvider.values) {
          launcher.launched.clear();
          await service.signInWithOAuth(provider);
          final wanted = switch (provider) {
            OAuthProvider.microsoft => 'azure',
            _ => provider.name,
          };
          expect(
            launcher.launched.single,
            contains('provider=$wanted'),
            reason: '$provider',
          );
        }
      });

      test('a launcher that breaks is a failure, not an exception', () async {
        launcher.throws = true;
        expect(
          await service.signInWithOAuth(OAuthProvider.google),
          left<AuthFailure, Unit>(const AuthFailure.failed()),
        );
      });

      test('a window that could not open is cancelled', () async {
        launcher.opens = false;
        expect(
          await service.signInWithOAuth(OAuthProvider.google),
          left<AuthFailure, Unit>(const AuthFailure.cancelled()),
        );
      });
    });

    group('passwords', () {
      test('a reset email is requested', () async {
        respond = (_) async => _json(200, <String, Object?>{});
        expect(
          await service.requestPasswordReset(email()),
          right<AuthFailure, Unit>(unit),
        );
        expect(requests.single.url.path, '/auth/v1/recover');
      });

      test('a reset email failure is mapped', () async {
        respond = (_) async => _json(429, {
          'error_code': 'over_email_send_rate_limit',
          'msg': 'too many emails',
        });
        expect(
          await service.requestPasswordReset(email()),
          left<AuthFailure, Unit>(const AuthFailure.rateLimited()),
        );
      });

      test('changing the password needs a session', () async {
        expect(
          await service.updatePassword(password('a new password')),
          left<AuthFailure, Unit>(const AuthFailure.notSignedIn()),
        );
      });

      test('changing the password works when signed in', () async {
        respond = (r) async => r.method == 'PUT'
            ? _json(200, _userJson())
            : _json(200, _sessionJson());
        await service.signInWithPassword(email(), password());
        expect(
          await service.updatePassword(password('a new password')),
          right<AuthFailure, Unit>(unit),
        );
      });
    });

    group('refreshing the session', () {
      test('renews the session', () async {
        respond = (_) async => _json(200, _sessionJson());
        await service.signInWithPassword(email(), password());
        expect(await service.refreshSession(), right<AuthFailure, Unit>(unit));
      });

      test('without a session it says the user is not signed in', () async {
        expect(
          await service.refreshSession(),
          left<AuthFailure, Unit>(const AuthFailure.notSignedIn()),
        );
      });

      test('offline is unavailable, not a sign-out', () async {
        respond = (_) async => _json(200, _sessionJson());
        await service.signInWithPassword(email(), password());
        respond = (_) async => throw const SocketException('offline');
        expect(
          await service.refreshSession(),
          left<AuthFailure, Unit>(const AuthFailure.unavailable()),
        );
      });
    });

    group('signing out', () {
      test('clears the session', () async {
        respond = (_) async => _json(200, _sessionJson());
        await service.signInWithPassword(email(), password());
        respond = (_) async => http.Response('', 204);
        expect(await service.signOut(), right<AuthFailure, Unit>(unit));
        expect(auth.currentSession, isNull);
      });

      test('succeeds locally when the server cannot be reached', () async {
        respond = (_) async => _json(200, _sessionJson());
        await service.signInWithPassword(email(), password());
        respond = (_) async => throw const SocketException('offline');
        expect(await service.signOut(), right<AuthFailure, Unit>(unit));
        expect(auth.currentSession, isNull);
      });

      test('signing out while signed out is fine', () async {
        expect(await service.signOut(), right<AuthFailure, Unit>(unit));
      });
    });

    group('access token', () {
      test('none when signed out', () async {
        expect(await service.accessToken(), const None());
      });

      test('the current token when signed in', () async {
        respond = (_) async => _json(200, _sessionJson());
        await service.signInWithPassword(email(), password());
        final token = (await service.accessToken()).toNullable();
        expect(token, isNotNull);
        expect(token.toString(), isNot(contains(token!.value)));
      });

      test('an expired token is refreshed first', () async {
        respond = (_) async =>
            _json(200, _sessionJson(lifetime: const Duration(seconds: -10)));
        await service.signInWithPassword(email(), password());
        var refreshed = false;
        respond = (r) async {
          refreshed = r.url.queryParameters['grant_type'] == 'refresh_token';
          return _json(200, _sessionJson(refresh: 'refresh-2'));
        };
        final token = await service.accessToken();
        expect(refreshed, isTrue);
        expect(token.isSome(), isTrue);
      });

      test(
        'an expired token that cannot be refreshed means no token',
        () async {
          respond = (_) async =>
              _json(200, _sessionJson(lifetime: const Duration(seconds: -10)));
          await service.signInWithPassword(email(), password());
          respond = (_) async => throw const SocketException('offline');
          expect(await service.accessToken(), const None());
        },
      );
    });
  });

  group('SupabasePushTokenRegistrar', () {
    late http.Response Function(http.Request) respond;
    late List<http.Request> sent;
    late SupabasePushTokenRegistrar registrar;
    final token = PushToken.create('device-token').getOrElse((f) => fail('$f'));

    setUp(() {
      sent = [];
      respond = (_) => http.Response('', 204);
      registrar = SupabasePushTokenRegistrar(
        sb.PostgrestClient(
          'https://abc.supabase.co/rest/v1',
          headers: {'apikey': _anonKey},
          httpClient: MockClient((request) async {
            sent.add(request);
            final reply = respond(request);
            // A real client attaches the request; PostgREST reads it.
            return http.Response(
              reply.body,
              reply.statusCode,
              request: request,
              headers: reply.headers,
            );
          }),
        ),
      );
    });

    test(
      'registers the token and platform through the database function',
      () async {
        expect(
          await registrar.register(token, PushPlatform.ios),
          right<PushFailure, Unit>(unit),
        );
        expect(sent.single.url.path, '/rest/v1/rpc/register_device_token');
        expect(jsonDecode(sent.single.body), {
          'p_token': 'device-token',
          'p_platform': 'ios',
        });
      },
    );

    test('unregisters a token', () async {
      expect(await registrar.unregister(token), right<PushFailure, Unit>(unit));
      expect(sent.single.url.path, '/rest/v1/rpc/unregister_device_token');
      expect(jsonDecode(sent.single.body), {'p_token': 'device-token'});
    });

    test('a database refusal is a failure', () async {
      respond = (_) => _json(401, {
        'code': '28000',
        'message': 'not signed in',
        'details': null,
        'hint': null,
      });
      expect(
        await registrar.register(token, PushPlatform.android),
        left<PushFailure, Unit>(const PushFailure.failed()),
      );
    });

    test('no connection is unavailable', () async {
      respond = (_) => throw const SocketException('offline');
      expect(
        await registrar.unregister(token),
        left<PushFailure, Unit>(const PushFailure.unavailable()),
      );
    });
  });

  test(
    'opt-in starts Supabase with the secure storage and registers it',
    () async {
      initSupabasePackage();
      SharedPreferences.setMockInitialValues({});
      final secure = FakeStorage();
      final getIt = GetIt.asNewInstance()
        ..registerSingleton<SupabaseConfig>(config())
        ..registerSingleton<SecureStorage>(secure)
        ..registerSingleton<AppLogger>(_MockLogger());
      await AppSupabasePackageModule().init(GetItHelper(getIt));
      final service = getIt<AuthService>();
      expect(service, isA<SupabaseAuthService>());
      expect(service.state, const AuthState.signedOut());
      expect(await service.accessToken(), const None());
      // The shared REST client is available once Supabase is up.
      expect(getIt<sb.PostgrestClient>(), isA<sb.PostgrestClient>());
      await sb.Supabase.instance.dispose();
      await getIt.reset();
    },
  );
}
