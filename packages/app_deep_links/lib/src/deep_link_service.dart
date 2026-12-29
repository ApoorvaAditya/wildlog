import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:app_deep_links/src/deep_link.dart';
import 'package:app_deep_links/src/deep_link_policy.dart';
import 'package:app_links/app_links.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Links that opened the app or arrived while it runs. Only links allowed by
/// the policy come through; the rest are dropped.
abstract interface class DeepLinkService {
  /// The link that launched the app, if any (read once, at startup).
  Option<DeepLink> get initial;

  /// Allowed links that arrive while the app is running.
  Stream<DeepLink> get links;
}

/// [DeepLinkService] backed by `app_links`.
///
/// Typestate: obtained only through [start], so the launching link is
/// already known. Dropped links are logged without their address, which may
/// carry tokens.
@Singleton(as: DeepLinkService)
final class AppLinksDeepLinkService implements DeepLinkService {
  new _(this.initial, this.links);

  /// Reads the launching link and starts listening.
  @factoryMethod
  @preResolve
  static Future<AppLinksDeepLinkService> start(
    DeepLinkPolicy policy,
    AppLogger logger,
  ) async {
    final appLinks = AppLinks();

    Option<DeepLink> accept(Uri? uri) {
      if (uri == null) return const None();
      final link = DeepLink.fromUri(uri, policy);
      if (link.isNone()) {
        logger.warning('Ignored a deep link that is not allowed');
      }
      return link;
    }

    Option<DeepLink> initial = const None();
    Uri? initialUri;
    try {
      initialUri = await appLinks.getInitialLink();
      initial = accept(initialUri);
    } on Object catch (error, stackTrace) {
      logger.error(
        'Could not read the launching deep link',
        error: error,
        stackTrace: stackTrace,
      );
    }

    var first = true;
    final links = appLinks.uriLinkStream
        // Some versions replay the launching link as the first event.
        .where((uri) {
          final replay = first && initialUri != null && uri == initialUri;
          first = false;
          return !replay;
        })
        .handleError((Object error, StackTrace stackTrace) {
          logger.error(
            'Deep link stream error',
            error: error,
            stackTrace: stackTrace,
          );
        })
        .map(accept)
        .expand((link) => [if (link case Some(:final value)) value])
        .asBroadcastStream();

    return AppLinksDeepLinkService._(initial, links);
  }

  @override
  final Option<DeepLink> initial;

  @override
  final Stream<DeepLink> links;
}
