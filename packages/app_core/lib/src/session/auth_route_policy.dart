import 'package:app_core/src/session/session_state.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_route_policy.freezed.dart';

typedef _Gate = ({String signIn, String home, Set<String> publics});

/// Decides where the router sends someone, given whether they are signed in.
///
/// Pure Dart: the router calls [redirect] from go_router's `redirect`.
/// Locations come from the app's typed routes (`const SignInRoute().location`),
/// never from hand-written strings.
///
/// Either nothing is gated ([open], the template's default: it has no
/// accounts) or the policy is [gated]: signed-out users may only see the
/// public locations and the sign-in location, signed-in users are sent away
/// from the sign-in location. The sign-in and home locations are checked to be
/// internal, so a policy that could redirect off-site cannot be built.
///
/// `copyWith` is disabled: it would let callers skip that check.
@Freezed(copyWith: false)
abstract class AuthRoutePolicy with _$AuthRoutePolicy {
  const new _();

  const factory _internal(Option<_Gate> gate) = _AuthRoutePolicy;

  /// Nothing is gated.
  static const AuthRoutePolicy open = AuthRoutePolicy._internal(None());

  /// A gated policy, or `None` when [signInLocation] or [homeLocation] is not
  /// an internal location (see [safeInternalLocation]).
  static Option<AuthRoutePolicy> gated({
    required String signInLocation,
    required String homeLocation,
    Set<String> publicLocations = const {},
  }) => safeInternalLocation(signInLocation).flatMap(
    (signIn) => safeInternalLocation(homeLocation).map(
      (home) => AuthRoutePolicy._internal(
        Some((signIn: signIn, home: home, publics: publicLocations)),
      ),
    ),
  );

  /// The location to redirect to, or `None` to stay where [location] is.
  Option<String> redirect(SessionState session, Uri location) => gate.flatMap(
    (gate) => switch (session) {
      SessionSignedOut() =>
        location.path == gate.signIn || gate.publics.contains(location.path)
            ? const None()
            : Some(
                Uri(
                  path: gate.signIn,
                  queryParameters: {'from': location.toString()},
                ).toString(),
              ),
      SessionSignedIn() =>
        location.path == gate.signIn
            ? Some(
                safeInternalLocation(location.queryParameters['from'])
                    .getOrElse(() => gate.home),
              )
            : const None(),
    },
  );
}

/// [value] when it is a location inside the app: it starts with a single `/`
/// and has no scheme, host or backslash. Anything else (`//evil.com`,
/// `https://evil.com`, `javascript:...`, `null`) is `None`, so a `from=`
/// parameter can never redirect the user to another site.
Option<String> safeInternalLocation(String? value) {
  if (value == null || !value.startsWith('/') || value.startsWith('//')) {
    return const None();
  }
  if (value.contains(r'\') || value.contains(RegExp(r'[\u0000-\u001f]'))) {
    return const None();
  }
  final uri = Uri.tryParse(value);
  return uri == null || uri.hasScheme || uri.hasAuthority
      ? const None()
      : Some(value);
}
