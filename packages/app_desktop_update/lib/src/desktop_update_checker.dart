import 'package:app_core/app_core.dart';
import 'package:app_desktop_update/src/desktop_update_types.dart';
import 'package:app_desktop_update/src/update_feed.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:url_launcher/url_launcher.dart';

/// Looks up whether a newer version of the desktop app exists, and opens its
/// download page. Never throws.
abstract interface class DesktopUpdateChecker {
  /// Reads the feed and compares it with the installed version.
  @useResult
  Future<Either<DesktopUpdateFailure, DesktopUpdateStatus>> check();

  /// Opens [download] in the user's browser (or the platform's handler).
  @useResult
  Future<Either<DesktopUpdateFailure, Unit>> openDownload(SecureUrl download);
}

/// Opens a download page. Never throws.
abstract interface class DownloadOpener {
  /// Opens [url]; `cannotOpen` when nothing handles it.
  @useResult
  Future<Either<DesktopUpdateFailure, Unit>> open(SecureUrl url);
}

/// [DownloadOpener] over `url_launcher`.
final class UrlLauncherDownloadOpener implements DownloadOpener {
  /// Creates the opener.
  const new();

  @override
  Future<Either<DesktopUpdateFailure, Unit>> open(SecureUrl url) async {
    try {
      final opened = await launchUrl(
        url.uri,
        mode: LaunchMode.externalApplication,
      );
      return opened
          ? right(unit)
          : left(const DesktopUpdateFailure.cannotOpen());
    } on Object {
      return left(const DesktopUpdateFailure.cannotOpen());
    }
  }
}

/// [DesktopUpdateChecker] driven by a JSON feed (see `parseUpdateFeed`) that
/// you host anywhere that serves static files over HTTPS: GitHub Pages or
/// Releases, S3, your own server.
///
/// It tells the app *that* an update exists and sends the user to the
/// download; it does not install anything. For in-place updates on macOS and
/// Windows use Sparkle or WinSparkle behind the same [DesktopUpdateChecker]
/// interface.
final class FeedDesktopUpdateChecker implements DesktopUpdateChecker {
  /// Checks the feed at the given URL through the source, for the platform,
  /// from the version in the installed app info.
  const new(
    this._feedUrl,
    this._platform,
    this._installed,
    this._source,
    this._opener,
  );

  final SecureUrl _feedUrl;
  final Option<DesktopPlatform> _platform;
  final AppInfo _installed;
  final UpdateFeedSource _source;
  final DownloadOpener _opener;

  @override
  Future<Either<DesktopUpdateFailure, DesktopUpdateStatus>> check() async {
    final platform = _platform.toEither(
      () => const DesktopUpdateFailure.unsupportedPlatform(),
    );
    final installed = AppVersion.create(_installed.version)
        .mapLeft((_) => const DesktopUpdateFailure.unknownInstalledVersion());
    return switch ((platform, installed)) {
      (Left(:final value), _) || (_, Left(:final value)) => left(value),
      (Right(value: final platform), Right(value: final installed)) =>
        (await _source.fetch(_feedUrl))
            .flatMap(parseUpdateFeed)
            .flatMap((feed) => statusFor(feed, platform, installed)),
    };
  }

  /// The status of [installed] against [feed] on [platform].
  @visibleForTesting
  static Either<DesktopUpdateFailure, DesktopUpdateStatus> statusFor(
    UpdateFeed feed,
    DesktopPlatform platform,
    AppVersion installed,
  ) {
    final release = feed.latest;
    final download = Option.fromNullable(release.downloads[platform]);
    return download
        .toEither(() => const DesktopUpdateFailure.noBuildForPlatform())
        .map((url) {
          final belowMinimum = feed.minimumVersion.match(
            () => false,
            installed.isBelow,
          );
          if (belowMinimum) {
            return DesktopUpdateStatus.required(
              release: release,
              download: url,
            );
          }
          return installed.isBelow(release.version)
              ? DesktopUpdateStatus.available(release: release, download: url)
              : const DesktopUpdateStatus.upToDate();
        });
  }

  @override
  Future<Either<DesktopUpdateFailure, Unit>> openDownload(SecureUrl download) =>
      _opener.open(download);
}
