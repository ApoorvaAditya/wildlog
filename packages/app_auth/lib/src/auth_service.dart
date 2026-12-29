import 'package:app_auth/src/auth_state.dart';
import 'package:app_auth/src/auth_types.dart';
import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';

/// Signs people in and out and says who is signed in. Never throws.
///
/// Implemented by an adapter for a backend (Supabase, Firebase, your own
/// server). The app only ever sees this interface, so changing backends means
/// registering another adapter.
///
/// An [AuthService] is also the [AccessTokenProvider]: the API client asks it
/// for the current token and gets a fresh one, or none when signed out.
abstract interface class AuthService implements AccessTokenProvider {
  /// Who is signed in now. Already restored from the previous session when
  /// the app starts (adapters are built that way), so there is no "unknown".
  AuthState get state;

  /// Every change of [state] (sign-in, sign-out, session expiry, a password
  /// recovery link).
  Stream<AuthState> get states;

  /// Creates an account.
  @useResult
  Future<Either<AuthFailure, SignUpOutcome>> signUp(
    AuthEmail email,
    AuthPassword password,
  );

  /// Signs in with email and password.
  @useResult
  Future<Either<AuthFailure, AuthUser>> signInWithPassword(
    AuthEmail email,
    AuthPassword password,
  );

  /// Starts a social sign-in (it opens a browser or system sheet). The result
  /// arrives on [states]; the returned value only says whether it could be
  /// started.
  @useResult
  Future<Either<AuthFailure, Unit>> signInWithOAuth(OAuthProvider provider);

  /// Emails a password-reset link to [email]. The result does not reveal
  /// whether an account exists.
  @useResult
  Future<Either<AuthFailure, Unit>> requestPasswordReset(AuthEmail email);

  /// Sets a new password for the signed-in (or recovering) user.
  @useResult
  Future<Either<AuthFailure, Unit>> updatePassword(AuthPassword password);

  /// Gets a new access token with the refresh token, after the server has
  /// rejected the current one. `AuthFailure.notSignedIn` means the session is
  /// over; `AuthFailure.unavailable` means try again later.
  @useResult
  Future<Either<AuthFailure, Unit>> refreshSession();

  /// Signs out. Succeeds locally even when the backend cannot be reached.
  @useResult
  Future<Either<AuthFailure, Unit>> signOut();
}
