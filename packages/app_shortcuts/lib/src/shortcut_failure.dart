import 'package:freezed_annotation/freezed_annotation.dart';

part 'shortcut_failure.freezed.dart';

/// Why the shortcuts could not be published.
@freezed
sealed class ShortcutFailure with _$ShortcutFailure {
  /// The platform refused or failed to publish the shortcuts.
  const factory unavailable() = ShortcutUnavailable;
}
