import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'deep_link_policy.freezed.dart';

/// Which incoming links the app accepts: the custom URL [schemes] it owns
/// (`myapp`) and the `https` [hosts] it has association files for
/// (`example.com`). Anything else is ignored, so another app or a web page
/// cannot steer yours.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class DeepLinkPolicy with _$DeepLinkPolicy {
  const new _();

  const factory _internal(Set<String> schemes, Set<String> hosts) =
      _DeepLinkPolicy;

  static final RegExp _scheme = RegExp(r'^[a-z][a-z0-9+.-]{1,31}$');
  static final RegExp _host = RegExp(
    r'^(?=.{1,253}$)([a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?\.)+[a-z]{2,63}$',
  );

  /// Schemes that must never be claimed as custom schemes.
  static const Set<String> reservedSchemes = {
    'http',
    'https',
    'file',
    'javascript',
    'data',
    'content',
    'blob',
    'ftp',
  };

  /// Validates [schemes] (lowercase, not reserved) and [hosts] (lowercase
  /// domain names); at least one of the two must be given.
  static Either<ValueFailure<String>, DeepLinkPolicy> create({
    Set<String> schemes = const {},
    Set<String> hosts = const {},
  }) {
    for (final scheme in schemes) {
      if (!_scheme.hasMatch(scheme) || reservedSchemes.contains(scheme)) {
        return left(ValueFailure.invalidFormat(failedValue: scheme));
      }
    }
    for (final host in hosts) {
      if (!_host.hasMatch(host)) {
        return left(ValueFailure.invalidFormat(failedValue: host));
      }
    }
    if (schemes.isEmpty && hosts.isEmpty) {
      return left(const ValueFailure.invalidFormat(failedValue: 'nothing'));
    }
    return right(
      DeepLinkPolicy._internal(
        Set.unmodifiable(schemes),
        Set.unmodifiable(hosts),
      ),
    );
  }
}
