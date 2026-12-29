import 'package:freezed_annotation/freezed_annotation.dart';

part 'permission_types.freezed.dart';

/// The runtime permissions the app can ask for. A closed set: only these can
/// be requested. Each one needs native setup first (see the package README),
/// or the platform silently answers "denied".
enum AppPermission {
  /// Camera.
  camera,

  /// Microphone.
  microphone,

  /// Photo library.
  photos,

  /// Location while the app is in use.
  location,

  /// Showing notifications.
  notifications,

  /// Contacts.
  contacts,
}

/// What the user (or the system) decided. The platform's `provisional` status
/// is [granted]: the permission works, quietly.
enum PermissionOutcome {
  /// Usable.
  granted,

  /// Not granted yet; asking again is allowed.
  denied,

  /// The user refused for good: only the system settings can change it, so
  /// offer `PermissionService.openSettings` instead of asking again.
  permanentlyDenied,

  /// Blocked by the system (parental controls, device policy).
  restricted,

  /// Granted for a subset (e.g. selected photos on iOS 14+).
  limited,
}

/// Why a permission operation could not complete.
@freezed
sealed class PermissionFailure with _$PermissionFailure {
  /// The platform could not answer (plugin missing on this platform, or the
  /// request failed).
  const factory unavailable() = PermissionUnavailable;
}
