import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_types.freezed.dart';

/// An email address: one `@`, no whitespace, a dotted domain, at most 254
/// characters. (Whether it exists is the backend's business: it sends a
/// confirmation mail.)
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class AuthEmail with _$AuthEmail {
  const new _();

  const factory _internal(String value) = _AuthEmail;

  static final RegExp _pattern = RegExp(r'^[^@\s]+@[^@\s.]+(\.[^@\s.]+)+$');

  /// Validates [input] (trimmed, compared lowercase by the backend).
  static Either<ValueFailure<String>, AuthEmail> create(String input) {
    final trimmed = input.trim();
    return trimmed.length <= 254 && _pattern.hasMatch(trimmed)
        ? right(AuthEmail._internal(trimmed))
        : left(ValueFailure.invalidFormat(failedValue: input));
  }
}

/// A password: 8 to 128 characters, nothing else required (long beats
/// complicated). The text is never echoed, in failures or in `toString`.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class AuthPassword with _$AuthPassword {
  const new _();

  const factory _internal(String value) = _AuthPassword;

  /// Shortest allowed password.
  static const int minLength = 8;

  /// Longest allowed password.
  static const int maxLength = 128;

  /// Validates [input]. The failed value is redacted.
  static Either<ValueFailure<String>, AuthPassword> create(String input) {
    final length = input.runes.length;
    if (length < minLength) {
      return left(
        const ValueFailure.belowMinimum(
          failedValue: '<redacted>',
          min: '$minLength',
        ),
      );
    }
    if (length > maxLength) {
      return left(
        const ValueFailure.aboveMaximum(
          failedValue: '<redacted>',
          max: '$maxLength',
        ),
      );
    }
    return right(AuthPassword._internal(input));
  }

  @override
  String toString() => 'AuthPassword(<redacted>)';
}

/// An opaque user identifier from the backend: 1 to 128 characters, no
/// whitespace.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class UserId with _$UserId {
  const new _();

  const factory _internal(String value) = _UserId;

  static final RegExp _pattern = RegExp(r'^\S{1,128}$');

  /// Validates [input].
  static Either<ValueFailure<String>, UserId> create(String input) =>
      _pattern.hasMatch(input)
      ? right(UserId._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));
}

/// The signed-in person.
@freezed
abstract class AuthUser with _$AuthUser {
  /// Creates a user. [email] is absent for sign-ins that do not share one.
  const factory({
    required UserId id,
    required Option<AuthEmail> email,
    required bool emailConfirmed,
  }) = _AuthUser;
}

/// Social sign-in providers. A closed set: an adapter maps each to its
/// backend's spelling and refuses (with `AuthFailure.failed`) one it is not
/// configured for.
enum OAuthProvider {
  /// Google.
  google,

  /// Sign in with Apple.
  apple,

  /// GitHub.
  github,

  /// Microsoft (Azure AD).
  microsoft,

  /// Facebook.
  facebook,
}

/// What signing up led to.
@freezed
sealed class SignUpOutcome with _$SignUpOutcome {
  /// The account is ready and the user is signed in.
  const factory signedIn(AuthUser user) = SignedInAfterSignUp;

  /// The backend sent a confirmation email to [email]; the user signs in
  /// after following the link.
  const factory confirmationRequired(AuthEmail email) = ConfirmationRequired;
}

/// Why an authentication request failed.
@freezed
sealed class AuthFailure with _$AuthFailure {
  /// Wrong email or password.
  const factory invalidCredentials() = AuthInvalidCredentials;

  /// The email has not been confirmed yet.
  const factory emailNotConfirmed() = AuthEmailNotConfirmed;

  /// An account with this email already exists.
  const factory emailAlreadyRegistered() = AuthEmailAlreadyRegistered;

  /// The backend rejected the password (for example a known-leaked one).
  const factory weakPassword() = AuthWeakPassword;

  /// Too many attempts; try again later.
  const factory rateLimited() = AuthRateLimited;

  /// The backend could not be reached.
  const factory unavailable() = AuthUnavailable;

  /// The user must sign in (again): there is no session, or it expired.
  const factory notSignedIn() = AuthNotSignedIn;

  /// The user closed the sign-in window.
  const factory cancelled() = AuthCancelled;

  /// Anything else.
  const factory failed() = AuthFailed;
}
