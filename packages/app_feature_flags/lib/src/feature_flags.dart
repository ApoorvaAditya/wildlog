import 'package:injectable/injectable.dart';

/// One feature flag. Implement it with an **enum** so the set of flags is
/// closed and typo-free, and spell the keys out (never `name`): they are
/// shared with the flag backend, so renaming an enum value must not change
/// them, and obfuscation must not either.
///
/// ```dart
/// enum AppFlag implements FeatureFlag {
///   newCheckout;
///
///   @override
///   String get key => switch (this) { newCheckout => 'new_checkout' };
///
///   @override
///   bool get defaultValue => switch (this) { newCheckout => false };
/// }
/// ```
abstract interface class FeatureFlag {
  /// The key of this flag in the backend. Lowercase `snake_case`, fixed
  /// forever once shipped.
  String get key;

  /// The value used until (or unless) a backend says otherwise. Also the
  /// answer when the backend is unreachable, so the app always has one.
  bool get defaultValue;
}

/// Answers whether a flag is on. Synchronous and total: it always has an
/// answer, because every [FeatureFlag] carries a default.
abstract interface class FeatureFlags {
  /// Whether [flag] is enabled right now.
  bool isEnabled(FeatureFlag flag);
}

/// Flags from a fixed map, falling back to each flag's default. The default
/// registration (empty map: every flag at its default); apps replace it with a
/// backend adapter (GrowthBook, PostHog, Remote Config, ...), or pass values
/// from build config.
@LazySingleton(as: FeatureFlags)
final class StaticFeatureFlags implements FeatureFlags {
  /// Flags with the given [overrides] (by key).
  const new([this.overrides = const {}]);

  /// Every flag at its default value.
  @factoryMethod
  const new defaults() : overrides = const {};

  /// Values that differ from the defaults, by flag key.
  final Map<String, bool> overrides;

  @override
  bool isEnabled(FeatureFlag flag) => overrides[flag.key] ?? flag.defaultValue;
}
