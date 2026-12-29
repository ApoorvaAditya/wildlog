import 'package:app_core/app_core.dart';
import 'package:app_desktop_update/src/desktop_update_types.dart';
import 'package:fpdart/fpdart.dart';
import 'package:http/http.dart' as http;
import 'package:meta/meta.dart';

/// What the feed says: the latest release and, optionally, the oldest version
/// still allowed to run.
typedef UpdateFeed = ({
  DesktopRelease latest,
  Option<AppVersion> minimumVersion,
});

/// Reads a feed document:
///
/// ```json
/// {
///   "latest": {
///     "version": "1.4.0",
///     "notes": "What changed (optional).",
///     "downloads": {
///       "macos": "https://example.com/app-1.4.0.dmg",
///       "windows": "https://example.com/app-1.4.0.msix",
///       "linux": "https://example.com/app-1.4.0.AppImage"
///     }
///   },
///   "minimumVersion": "1.2.0"
/// }
/// ```
///
/// Platforms the app does not know and downloads that are not valid `https`
/// URLs are skipped; a release left with no download, a bad version, or a bad
/// `minimumVersion` makes the whole feed invalid. Never throws.
Either<DesktopUpdateFailure, UpdateFeed> parseUpdateFeed(String body) {
  const bad = DesktopUpdateFailure.badFeed();
  final root = decodeJsonObject(body).toEither(() => bad);
  return root.flatMap((json) {
    final latest = switch (json['latest']) {
      final Map<String, dynamic> map => _release(map),
      _ => left<DesktopUpdateFailure, DesktopRelease>(bad),
    };
    final minimum = switch (json['minimumVersion']) {
      null => right<DesktopUpdateFailure, Option<AppVersion>>(const None()),
      final String text => AppVersion.create(text).bimap((_) => bad, Some.new),
      _ => left<DesktopUpdateFailure, Option<AppVersion>>(bad),
    };
    return latest.flatMap(
      (release) => minimum.map((min) => (latest: release, minimumVersion: min)),
    );
  });
}

Either<DesktopUpdateFailure, DesktopRelease> _release(
  Map<String, dynamic> json,
) {
  const bad = DesktopUpdateFailure.badFeed();
  final version = switch (json['version']) {
    final String text => AppVersion.create(text).mapLeft((_) => bad),
    _ => left<DesktopUpdateFailure, AppVersion>(bad),
  };
  final downloads = <DesktopPlatform, SecureUrl>{
    if (json['downloads'] case final Map<String, dynamic> map)
      for (final platform in DesktopPlatform.values)
        if (map[platform.name] case final String url)
          ...SecureUrl.create(url).match((_) => const {}, (u) => {platform: u}),
  };
  final notes = switch (json['notes']) {
    final String text when text.trim().isNotEmpty => some(text.trim()),
    _ => none<String>(),
  };
  return version.flatMap(
    (v) => DesktopRelease.create(
      version: v,
      downloads: downloads,
      notes: notes,
    ).mapLeft((_) => bad),
  );
}

/// Fetches the feed document. Never throws.
abstract interface class UpdateFeedSource {
  /// The body of the feed at [url]: `unavailable` when it cannot be fetched,
  /// `badFeed` when it is absurdly large.
  @useResult
  Future<Either<DesktopUpdateFailure, String>> fetch(SecureUrl url);
}

/// [UpdateFeedSource] over `package:http`, with a timeout and a size limit.
final class HttpUpdateFeedSource implements UpdateFeedSource {
  /// Fetches with [_client], giving up after [timeout].
  const new(this._client, {this.timeout = const Duration(seconds: 10)});

  /// The largest feed accepted, so a wrong URL cannot flood memory.
  static const int maxBytes = 256 * 1024;

  final http.Client _client;

  /// How long to wait for the feed.
  final Duration timeout;

  @override
  Future<Either<DesktopUpdateFailure, String>> fetch(SecureUrl url) async {
    try {
      final response = await _client.get(url.uri).timeout(timeout);
      if (response.statusCode != 200) {
        return left(const DesktopUpdateFailure.unavailable());
      }
      return response.bodyBytes.length > maxBytes
          ? left(const DesktopUpdateFailure.badFeed())
          : right(response.body);
    } on Object {
      return left(const DesktopUpdateFailure.unavailable());
    }
  }
}
