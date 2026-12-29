import 'package:app_core/app_core.dart';
import 'package:app_url/src/launch_failure.dart';
import 'package:app_url/src/launch_targets.dart';
import 'package:app_url/src/url_service.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:url_launcher/url_launcher.dart' as launcher;

/// [UrlService] backed by `url_launcher`.
@LazySingleton(as: UrlService)
final class UrlLauncherService implements UrlService {
  /// Creates the service.
  const new();

  @override
  Future<Either<LaunchFailure, Unit>> openWebLink(
    HttpUrl url, {
    LinkMode mode = LinkMode.externalApp,
  }) => _open(url.uri, switch (mode) {
    LinkMode.externalApp => launcher.LaunchMode.externalApplication,
    LinkMode.inApp => launcher.LaunchMode.inAppBrowserView,
  });

  @override
  Future<Either<LaunchFailure, Unit>> composeEmail(
    EmailAddress to, {
    Option<EmailText> subject = const None(),
    Option<EmailText> body = const None(),
  }) {
    // `Uri(queryParameters:)` would encode spaces as `+`, which mail clients
    // show literally: build the query with percent-encoding.
    final parts = [
      ?subject
          .map((s) => 'subject=${Uri.encodeComponent(s.value)}')
          .toNullable(),
      ?body.map((b) => 'body=${Uri.encodeComponent(b.value)}').toNullable(),
    ];
    return _open(
      Uri(
        scheme: 'mailto',
        path: to.value,
        query: parts.isEmpty ? null : parts.join('&'),
      ),
      launcher.LaunchMode.externalApplication,
    );
  }

  @override
  Future<Either<LaunchFailure, Unit>> call(PhoneNumber number) => _open(
    Uri(scheme: 'tel', path: number.value),
    launcher.LaunchMode.externalApplication,
  );

  Future<Either<LaunchFailure, Unit>> _open(
    Uri uri,
    launcher.LaunchMode mode,
  ) async {
    try {
      final opened = await launcher.launchUrl(uri, mode: mode);
      return opened ? right(unit) : left(const LaunchFailure.cannotOpen());
    } on Object {
      return left(const LaunchFailure.failed());
    }
  }
}
