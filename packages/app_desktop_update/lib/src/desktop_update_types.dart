import 'package:app_core/app_core.dart';
import 'package:flutter/foundation.dart' show TargetPlatform;
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'desktop_update_types.freezed.dart';

/// The desktop operating systems an app is distributed for.
enum DesktopPlatform {
  /// macOS.
  macos,

  /// Windows.
  windows,

  /// Linux.
  linux;

  /// The desktop platform for [target], or `None` on mobile and web.
  static Option<DesktopPlatform> fromTarget(TargetPlatform target) =>
      switch (target) {
        TargetPlatform.macOS => const Some(macos),
        TargetPlatform.windows => const Some(windows),
        TargetPlatform.linux => const Some(linux),
        TargetPlatform.android ||
        TargetPlatform.iOS ||
        TargetPlatform.fuchsia => const None(),
      };
}

/// An absolute `https` URL. Update feeds and downloads must be encrypted: a
/// plain `http` feed could be rewritten on the way to point at a malicious
/// download.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class SecureUrl with _$SecureUrl {
  const new _();

  const factory _internal(HttpUrl url) = _SecureUrl;

  /// Validates [input]: an `https` URL with a host.
  static Either<ValueFailure<String>, SecureUrl> create(String input) =>
      HttpUrl.create(input).flatMap(
        (url) => url.uri.isScheme('https')
            ? right(SecureUrl._internal(url))
            : left(ValueFailure.invalidFormat(failedValue: input)),
      );

  /// The URL as a [Uri].
  Uri get uri => url.uri;

  @override
  String toString() => url.toString();
}

/// A published version of the app and where to get it on each platform.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class DesktopRelease with _$DesktopRelease {
  const new _();

  const factory _internal({
    required AppVersion version,
    required Option<String> notes,
    required Map<DesktopPlatform, SecureUrl> downloads,
  }) = _DesktopRelease;

  /// The release, or a failure when it has no download at all (a release
  /// nobody can get is not a release).
  static Either<ValueFailure<String>, DesktopRelease> create({
    required AppVersion version,
    required Map<DesktopPlatform, SecureUrl> downloads,
    Option<String> notes = const None(),
  }) => downloads.isEmpty
      ? left(ValueFailure.invalidFormat(failedValue: '$version'))
      : right(
          DesktopRelease._internal(
            version: version,
            notes: notes,
            downloads: Map.unmodifiable(downloads),
          ),
        );
}

/// Where the installed app stands against the feed.
@freezed
sealed class DesktopUpdateStatus with _$DesktopUpdateStatus {
  /// The installed version is the latest (or newer).
  const factory upToDate() = DesktopUpToDate;

  /// A newer [release] exists; [download] is its page for this platform.
  const factory available({
    required DesktopRelease release,
    required SecureUrl download,
  }) = DesktopUpdateAvailable;

  /// The installed version is below the feed's minimum: the app should not be
  /// used until it is updated.
  const factory required({
    required DesktopRelease release,
    required SecureUrl download,
  }) = DesktopUpdateRequired;
}

/// Why checking for an update, or opening its download, did not work.
@freezed
sealed class DesktopUpdateFailure with _$DesktopUpdateFailure {
  /// The feed could not be fetched (offline, server error, timeout).
  const factory unavailable() = DesktopUpdateUnavailable;

  /// The feed was fetched but is not a valid feed.
  const factory badFeed() = DesktopUpdateBadFeed;

  /// The installed version is not `major.minor.patch`.
  const factory unknownInstalledVersion() = DesktopUpdateUnknownInstalled;

  /// This is not a desktop platform.
  const factory unsupportedPlatform() = DesktopUpdateUnsupportedPlatform;

  /// The feed has no download for this platform.
  const factory noBuildForPlatform() = DesktopUpdateNoBuild;

  /// The download page could not be opened.
  const factory cannotOpen() = DesktopUpdateCannotOpen;
}

/// The app's update settings: where the feed lives.
@freezed
abstract class DesktopUpdateSettings with _$DesktopUpdateSettings {
  /// Creates the settings.
  const factory({required SecureUrl feedUrl}) = _DesktopUpdateSettings;
}
