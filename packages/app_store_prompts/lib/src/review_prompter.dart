/// Asks the store for an in-app review at the right moment. Never throws.
abstract interface class ReviewPrompter {
  /// Records that the app launched. Call once per launch.
  Future<void> recordLaunch();

  /// Requests the system review dialog if the policy allows it and the
  /// platform supports it. Returns whether a request was made. Call at a
  /// moment the user is happy (after a success), never on launch.
  Future<bool> requestReviewIfDue();
}
