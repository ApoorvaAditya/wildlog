/// Whose data a store holds, which decides when it is erased.
enum StorageScope {
  /// Belongs to this installation: theme, language, consent, the app lock.
  /// Kept when the user signs out.
  device,

  /// Belongs to the signed-in user: cached account data. Erased on sign-out,
  /// so the next person on this device never sees it.
  user,
}
