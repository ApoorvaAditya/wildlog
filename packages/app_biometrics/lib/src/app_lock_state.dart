import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_lock_state.freezed.dart';

/// Whether the app's content may be shown. Exhaustive, so the UI must handle
/// every case.
@freezed
sealed class AppLockState with _$AppLockState {
  /// The user has not turned the lock on.
  const factory disabled() = AppLockDisabled;

  /// The lock is on and the user has authenticated.
  const factory unlocked() = AppLockUnlocked;

  /// The lock is on and the user must authenticate to see the content.
  const factory locked() = AppLockLocked;
}
