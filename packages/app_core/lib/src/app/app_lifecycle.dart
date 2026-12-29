/// Where the app is in its OS lifecycle (mirrors Flutter's
/// `AppLifecycleState` without depending on Flutter).
enum AppLifecycleStatus {
  /// Visible and receiving input.
  resumed,

  /// Visible but not receiving input (e.g. a system dialog is on top).
  inactive,

  /// Not visible (desktop/web: minimised or tab hidden).
  hidden,

  /// Not visible and may be suspended by the OS (mobile).
  paused,

  /// The engine is running without a view (app is being torn down).
  detached,
}

/// Reports lifecycle transitions, e.g. to pause work when the app goes to
/// the background or refresh data when it returns.
abstract interface class AppLifecycle {
  /// The current status.
  AppLifecycleStatus get current;

  /// Emits every transition.
  Stream<AppLifecycleStatus> get changes;
}
