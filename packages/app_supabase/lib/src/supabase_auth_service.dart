import 'dart:async';

import 'package:app_auth/app_auth.dart';
import 'package:app_core/app_core.dart';
import 'package:app_supabase/src/secure_session_storage.dart';
import 'package:app_supabase/src/supabase_config.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

/// [AuthService] backed by Supabase Auth (GoTrue).
///
/// Typestate: obtained only through [start], which initialises Supabase with
/// the session kept in secure storage and restores the previous session, so
/// [state] is already right when the app starts.
@Singleton(as: AuthService)
final class SupabaseAuthService implements AuthService {
  new _(this._auth, this._config, this._logger, this._state);

  /// Initialises Supabase (once) and restores the saved session.
  @factoryMethod
  @preResolve
  static Future<SupabaseAuthService> start(
    SupabaseConfig config,
    SecureStorage secure,
    AppLogger logger,
  ) async {
    final supabase = await sb.Supabase.initialize(
      url: config.url.toString(),
      publishableKey: config.publishableKey,
      authOptions: sb.FlutterAuthClientOptions(
        localStorage: SecureSessionStorage(secure),
        pkceAsyncStorage: SecureGotrueStorage(secure),
      ),
    );
    final service = await startWith(supabase.client.auth, config, logger);
    return service;
  }

  /// [start] over a prepared `GoTrueClient` (tests, custom clients).
  @visibleForTesting
  static Future<SupabaseAuthService> startWith(
    sb.GoTrueClient auth,
    SupabaseConfig config,
    AppLogger logger,
  ) async {
    final service = SupabaseAuthService._(
      auth,
      config,
      logger,
      _stateOf(auth.currentSession?.user, recovering: false),
    );
    service._subscription = auth.onAuthStateChange.listen(
      service._onChange,
      onError: (Object error, StackTrace stackTrace) => logger.error(
        'Auth state error',
        error: error,
        stackTrace: stackTrace,
      ),
    );
    return service;
  }

  final sb.GoTrueClient _auth;
  final SupabaseConfig _config;
  final AppLogger _logger;
  final StreamController<AuthState> _controller =
      StreamController<AuthState>.broadcast();
  late final StreamSubscription<sb.AuthState> _subscription;

  AuthState _state;

  @override
  AuthState get state => _state;

  @override
  Stream<AuthState> get states => _controller.stream;

  void _onChange(sb.AuthState change) {
    final next = stateFor(change.event, change.session?.user);
    // A token refresh must not look like a new sign-in to listeners.
    if (next == _state) return;
    _state = next;
    _controller.add(next);
  }

  /// The app's state after Supabase reports [event] for [user].
  @visibleForTesting
  static AuthState stateFor(sb.AuthChangeEvent event, sb.User? user) =>
      switch (event) {
        sb.AuthChangeEvent.signedOut ||
        // ignore: deprecated_member_use (a case of the enum; never emitted)
        sb.AuthChangeEvent.userDeleted => const AuthState.signedOut(),
        sb.AuthChangeEvent.passwordRecovery => _stateOf(user, recovering: true),
        sb.AuthChangeEvent.initialSession ||
        sb.AuthChangeEvent.signedIn ||
        sb.AuthChangeEvent.tokenRefreshed ||
        sb.AuthChangeEvent.userUpdated ||
        sb.AuthChangeEvent.mfaChallengeVerified => _stateOf(
          user,
          recovering: false,
        ),
      };

  /// The auth state for [user]: signed out when there is none or its id is
  /// not a valid [UserId].
  static AuthState _stateOf(sb.User? user, {required bool recovering}) =>
      _userOf(user).match(
        () => const AuthState.signedOut(),
        (u) => recovering
            ? AuthState.recoveringPassword(u)
            : AuthState.signedIn(u),
      );

  static Option<AuthUser> _userOf(sb.User? user) {
    if (user == null) return const None();
    return UserId.create(user.id).toOption().map(
      (id) => AuthUser(
        id: id,
        email: Option.fromNullable(user.email)
            .flatMap((e) => AuthEmail.create(e).toOption()),
        emailConfirmed: user.emailConfirmedAt != null,
      ),
    );
  }

  /// Maps what Supabase throws to the failure the app handles.
  static AuthFailure _failureOf(sb.AuthException e) => switch (e) {
    sb.AuthRetryableFetchException() => const AuthFailure.unavailable(),
    sb.AuthSessionMissingException() => const AuthFailure.notSignedIn(),
    sb.AuthWeakPasswordException() => const AuthFailure.weakPassword(),
    _ => switch (e.code) {
      'invalid_credentials' => const AuthFailure.invalidCredentials(),
      'email_not_confirmed' => const AuthFailure.emailNotConfirmed(),
      'user_already_exists' ||
      'email_exists' => const AuthFailure.emailAlreadyRegistered(),
      'weak_password' => const AuthFailure.weakPassword(),
      'over_request_rate_limit' ||
      'over_email_send_rate_limit' ||
      'over_sms_send_rate_limit' => const AuthFailure.rateLimited(),
      'session_not_found' ||
      'session_expired' ||
      'refresh_token_not_found' ||
      'refresh_token_already_used' ||
      'no_authorization' => const AuthFailure.notSignedIn(),
      _ =>
        e.statusCode == '429'
            ? const AuthFailure.rateLimited()
            : const AuthFailure.failed(),
    },
  };

  Future<Either<AuthFailure, T>> _guard<T>(
    String what,
    Future<Either<AuthFailure, T>> Function() run,
  ) async {
    try {
      return await run();
    } on sb.AuthException catch (error) {
      return left(_failureOf(error));
    } on Object catch (error, stackTrace) {
      _logger.error('Could not $what', error: error, stackTrace: stackTrace);
      return left(const AuthFailure.failed());
    }
  }

  @override
  Future<Either<AuthFailure, SignUpOutcome>> signUp(
    AuthEmail email,
    AuthPassword password,
  ) => _guard('sign up', () async {
    final response = await _auth.signUp(
      email: email.value,
      password: password.value,
      emailRedirectTo: _config.authRedirect.map((u) => '$u').toNullable(),
    );
    // With email confirmation on, signing up an address that already has an
    // account answers with an "obfuscated" user that has no identities.
    if (response.user?.identities?.isEmpty ?? false) {
      return left(const AuthFailure.emailAlreadyRegistered());
    }
    final user = _userOf(response.session?.user);
    return right(
      user.match(
        () => SignUpOutcome.confirmationRequired(email),
        SignUpOutcome.signedIn,
      ),
    );
  });

  @override
  Future<Either<AuthFailure, AuthUser>> signInWithPassword(
    AuthEmail email,
    AuthPassword password,
  ) => _guard('sign in', () async {
    final response = await _auth.signInWithPassword(
      email: email.value,
      password: password.value,
    );
    return _userOf(response.session?.user)
        .toEither(() => const AuthFailure.failed());
  });

  @override
  Future<Either<AuthFailure, Unit>> signInWithOAuth(OAuthProvider provider) =>
      _guard('start the social sign-in', () async {
        final launched = await _auth.signInWithOAuth(switch (provider) {
          OAuthProvider.google => sb.OAuthProvider.google,
          OAuthProvider.apple => sb.OAuthProvider.apple,
          OAuthProvider.github => sb.OAuthProvider.github,
          OAuthProvider.microsoft => sb.OAuthProvider.azure,
          OAuthProvider.facebook => sb.OAuthProvider.facebook,
        }, redirectTo: _config.authRedirect.map((u) => '$u').toNullable());
        return launched
            ? right<AuthFailure, Unit>(unit)
            : left<AuthFailure, Unit>(const AuthFailure.cancelled());
      });

  @override
  Future<Either<AuthFailure, Unit>> requestPasswordReset(AuthEmail email) =>
      _guard('send the reset email', () async {
        await _auth.resetPasswordForEmail(
          email.value,
          redirectTo: _config.authRedirect.map((u) => '$u').toNullable(),
        );
        return right(unit);
      });

  @override
  Future<Either<AuthFailure, Unit>> updatePassword(AuthPassword password) =>
      _guard('change the password', () async {
        await _auth.updateUser(sb.UserAttributes(password: password.value));
        return right(unit);
      });

  @override
  Future<Either<AuthFailure, Unit>> refreshSession() =>
      _guard('refresh the session', () async {
        await _auth.refreshSession();
        return right(unit);
      });

  @override
  Future<Either<AuthFailure, Unit>> signOut() async {
    try {
      await _auth.signOut();
    } on Object catch (error, stackTrace) {
      // The server could not be told; the local session is cleared anyway.
      _logger.warning(
        'Sign-out could not reach the server',
        error: error,
        stackTrace: stackTrace,
      );
    }
    // Supabase clears the local session whether or not the server answered.
    return right(unit);
  }

  @override
  Future<Option<AccessToken>> accessToken() async {
    try {
      var session = _auth.currentSession;
      if (session == null) return const None();
      if (session.isExpired) {
        session = (await _auth.refreshSession()).session;
      }
      return Option.fromNullable(session?.accessToken)
          .flatMap((t) => AccessToken.create(t).toOption());
    } on Object {
      // Expired and could not be refreshed (offline, revoked): no token, and
      // the request goes out unauthenticated rather than failing here.
      return const None();
    }
  }

  /// Stops listening to Supabase.
  Future<void> dispose() async {
    await _subscription.cancel();
    await _controller.close();
  }
}
