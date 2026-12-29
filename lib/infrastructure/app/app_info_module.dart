import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Reads [AppInfo] from the platform once, before the app starts.
@module
abstract class AppInfoModule {
  /// Name, package id, version and build number of the running binary.
  @preResolve
  @singleton
  Future<AppInfo> appInfo() async {
    final info = await PackageInfo.fromPlatform();
    return AppInfo.fromPlatform(
      appName: info.appName,
      packageName: info.packageName,
      version: info.version,
      buildNumber: info.buildNumber,
    );
  }
}
