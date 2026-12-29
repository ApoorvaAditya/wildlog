import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Stubs the OS plugins the app touches at startup, so the real app can run
/// in Flutter's headless test VM, where no native plugin exists:
///
/// - `path_provider`: a fresh temporary directory (so Hive does real file
///   I/O, in isolation, and every run starts with empty storage),
/// - `package_info_plus`: fixed app name and version.
///
/// Everything else (DI, bootstrap, bloc, Hive, routing, l10n) is the real
/// code. `flutter_secure_storage`, connectivity and lifecycle are only
/// created lazily and are not used by this flow.
///
/// The temporary directory is deleted when the test ends.
void installHeadlessPlatform() {
  final directory = Directory.systemTemp.createTempSync('template_e2e_');
  addTearDown(() => directory.deleteSync(recursive: true));

  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
    ..setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (call) async => switch (call.method) {
        'getApplicationDocumentsDirectory' ||
        'getApplicationSupportDirectory' ||
        'getTemporaryDirectory' ||
        'getLibraryDirectory' => directory.path,
        _ => throw MissingPluginException(call.method),
      },
    )
    ..setMockMethodCallHandler(
      const MethodChannel('dev.fluttercommunity.plus/package_info'),
      (call) async => switch (call.method) {
        'getAll' => <String, String>{
          'appName': 'Template',
          'packageName': 'com.example.template',
          'version': '1.0.0',
          'buildNumber': '1',
          'buildSignature': '',
        },
        _ => throw MissingPluginException(call.method),
      },
    );
}
