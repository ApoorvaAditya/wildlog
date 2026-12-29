import 'package:app_core/app_core.dart';

/// The package's own local stores (names are on-disk file names: they never
/// change).
enum PrivacyNamespace implements StorageNamespace {
  /// The user's consent decisions.
  consent;

  @override
  String get storageName => switch (this) {
    consent => 'privacy_consent',
  };

  @override
  StorageScope get scope => switch (this) {
    consent => StorageScope.device,
  };

  @override
  List<StorageMigration> get migrations => switch (this) {
    consent => const [],
  };
}
