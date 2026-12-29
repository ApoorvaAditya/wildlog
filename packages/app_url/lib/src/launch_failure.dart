import 'package:freezed_annotation/freezed_annotation.dart';

part 'launch_failure.freezed.dart';

/// Why a link could not be opened.
@freezed
sealed class LaunchFailure with _$LaunchFailure {
  /// Nothing on this device handles it (no mail app configured, no dialer,
  /// no browser, or the platform forbids it).
  const factory cannotOpen() = LaunchCannotOpen;

  /// The platform reported an error while opening it.
  const factory failed() = LaunchFailed;
}
