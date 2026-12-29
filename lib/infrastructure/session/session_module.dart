import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';

/// Registers how the router gates screens.
@module
abstract class SessionModule {
  /// Nothing is gated, because the template has no accounts. An app with
  /// sign-in registers a gated policy built from its typed routes:
  ///
  /// ```dart
  /// AuthRoutePolicy.gated(
  ///   signInLocation: const SignInRoute().location,
  ///   homeLocation: const HomeRoute().location,
  ///   publicLocations: {const AboutRoute().location},
  /// ).getOrElse(() => AuthRoutePolicy.open)
  /// ```
  @lazySingleton
  AuthRoutePolicy authRoutePolicy() => AuthRoutePolicy.open;
}
