import 'package:app_core/app_core.dart';

/// The package's own store. Prefixed so it never collides with the app's.
enum OnboardingNamespace implements StorageNamespace {
  /// Which onboarding steps this installation has finished.
  progress;

  @override
  String get storageName => switch (this) {
    progress => 'onboarding_progress',
  };

  /// Onboarding belongs to the installation, not to an account: signing out
  /// does not show the welcome screens again.
  @override
  StorageScope get scope => switch (this) {
    progress => StorageScope.device,
  };

  @override
  List<StorageMigration> get migrations => switch (this) {
    progress => const [],
  };
}

/// DI name of the onboarding store.
const String onboardingStorage = 'onboarding_progress';
