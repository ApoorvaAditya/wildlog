import 'package:app_push/app_push.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

/// Marks this package as an injectable micro-package: code generation emits
/// `AppPushFcmPackageModule`. It registers the `PushService` and the device's
/// `PushDevice`, and needs the app's `AppLogger` and the app's
/// `FirebaseOptions` (from `firebase_options.dart`), so list it in
/// `externalPackageModulesAfter`.
@InjectableInit.microPackage()
void initPushFcmPackage() {}

/// Provides the device the token belongs to.
@module
abstract class FcmPlatformModule {
  /// The device the app runs on, for `PushRegistration`.
  @lazySingleton
  PushDevice pushDevice() => PushDevice(_platformOf(defaultTargetPlatform));
}

PushPlatform _platformOf(TargetPlatform platform) => switch (platform) {
  TargetPlatform.android => PushPlatform.android,
  TargetPlatform.iOS => PushPlatform.ios,
  TargetPlatform.macOS => PushPlatform.macos,
  TargetPlatform.windows => PushPlatform.windows,
  TargetPlatform.linux => PushPlatform.linux,
  TargetPlatform.fuchsia => PushPlatform.android,
};
