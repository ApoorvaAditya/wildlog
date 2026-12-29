import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'supabase_config.freezed.dart';

/// Where the Supabase project is and the key an app may ship with.
///
/// The key is the **publishable** (anon) key, which is meant to be public:
/// Row Level Security in your database is what protects data. The secret
/// (`service_role`) key bypasses that security entirely and must never be in
/// an app, so a config that holds one cannot be built.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class SupabaseConfig with _$SupabaseConfig {
  const new _();

  const factory _internal(
    HttpUrl url,
    String publishableKey,
    Option<Uri> authRedirect,
  ) = _SupabaseConfig;

  /// Hosts where plain `http` is allowed: a local `supabase start` stack, as
  /// seen from the machine, the Android emulator or a LAN device.
  static final RegExp _localHost = RegExp(
    r'^(localhost|127\.0\.0\.1|10\.0\.2\.2|192\.168\.\d+\.\d+)$',
  );

  /// Validates the project [url] (`https`, or `http` for a local stack), the
  /// [publishableKey] (not a secret key) and, when given, [authRedirect]: the
  /// deep link social sign-in and password-reset links return to
  /// (`myapp://auth-callback`, an absolute URI with a scheme).
  static Either<ValueFailure<String>, SupabaseConfig> create({
    required String url,
    required String publishableKey,
    Option<String> authRedirect = const None(),
  }) {
    final HttpUrl httpUrl;
    switch (HttpUrl.create(url)) {
      case Left():
        return left(ValueFailure.invalidFormat(failedValue: url));
      case Right(:final value):
        httpUrl = value;
    }
    if (!httpUrl.uri.isScheme('https') &&
        !_localHost.hasMatch(httpUrl.uri.host)) {
      return left(ValueFailure.invalidFormat(failedValue: url));
    }
    if (!_isPublishableKey(publishableKey)) {
      // Never echo the key: it may be a real secret.
      return left(const ValueFailure.invalidFormat(failedValue: '<redacted>'));
    }
    final redirect = authRedirect.map(Uri.tryParse);
    final unusable = redirect.filter((u) => u == null || !u.hasScheme);
    if (unusable.isSome()) {
      return left(
        ValueFailure.invalidFormat(
          failedValue: authRedirect.toNullable() ?? '',
        ),
      );
    }
    return right(
      SupabaseConfig._internal(
        httpUrl,
        publishableKey.trim(),
        redirect.flatMap(Option.fromNullable),
      ),
    );
  }

  /// Whether [key] looks like a key meant for clients: not blank, not a
  /// `sb_secret_` key, and (for a legacy JWT key) not the `service_role`.
  static bool _isPublishableKey(String key) {
    final trimmed = key.trim();
    if (trimmed.isEmpty || trimmed.contains(RegExp(r'\s'))) return false;
    if (trimmed.startsWith('sb_secret_')) return false;
    if (trimmed.startsWith('sb_publishable_')) return true;
    final parts = trimmed.split('.');
    if (parts.length != 3) return false;
    try {
      final payload = utf8.decode(
        base64Url.decode(base64Url.normalize(parts[1])),
      );
      return decodeJsonObject(payload)
          .match(() => false, (claims) => claims['role'] == 'anon');
    } on Object {
      return false;
    }
  }

  @override
  String toString() => 'SupabaseConfig(${url.uri.host}, <key hidden>)';
}
