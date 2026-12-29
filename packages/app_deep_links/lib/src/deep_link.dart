import 'package:app_deep_links/src/deep_link_policy.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'deep_link.freezed.dart';

/// An incoming link the app accepts, reduced to the in-app [location] to open
/// (always starts with a single `/`, e.g. `/posts/42?ref=mail`).
///
/// Only links allowed by a `DeepLinkPolicy` can become one: the right scheme
/// or an allowed `https` host, no credentials, no non-default port, no `.`
/// or `..` path segments, at most [maxLength] characters. The fragment is
/// dropped.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class DeepLink with _$DeepLink {
  const new _();

  const factory _internal(String location) = _DeepLink;

  /// Longest accepted location.
  static const int maxLength = 2048;

  /// `Some` when [uri] is allowed by [policy].
  static Option<DeepLink> fromUri(Uri uri, DeepLinkPolicy policy) {
    if (uri.userInfo.isNotEmpty) return const None();
    final scheme = uri.scheme.toLowerCase();

    final String path;
    if (scheme == 'https') {
      if (!policy.hosts.contains(uri.host.toLowerCase())) return const None();
      if (uri.hasPort && uri.port != 443) return const None();
      path = uri.path;
    } else if (policy.schemes.contains(scheme)) {
      // `myapp://posts/42`: the "host" is the first path segment.
      path = '/${uri.host}${uri.path}'.replaceFirst(RegExp('^//+'), '/');
    } else {
      return const None();
    }

    final segments = path.split('/').where((s) => s.isNotEmpty);
    final tricky = segments.any((s) {
      final decoded = Uri.decodeComponent(s);
      return decoded == '.' || decoded == '..' || decoded.contains('/');
    });
    if (tricky) return const None();

    final cleanPath = path.isEmpty ? '/' : path;
    if (!cleanPath.startsWith('/') || cleanPath.startsWith('//')) {
      return const None();
    }
    final location = uri.hasQuery ? '$cleanPath?${uri.query}' : cleanPath;
    return location.length > maxLength
        ? const None()
        : Some(DeepLink._internal(location));
  }
}
