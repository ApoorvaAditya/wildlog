import 'package:app_core/app_core.dart';
import 'package:test/test.dart';

void main() {
  test('release combines package, version and build number', () {
    final info = AppInfo.fromPlatform(
      appName: 'Template',
      packageName: 'com.example.app',
      version: '1.2.3',
      buildNumber: '45',
    );
    expect(info.release, 'com.example.app@1.2.3+45');
  });

  test('blank parts are replaced, so no part is ever blank', () {
    final info = AppInfo.fromPlatform(
      appName: ' ',
      packageName: '',
      version: '\t',
      buildNumber: '',
    );
    expect(info.appName, 'App');
    expect(info.release, 'unknown@0.0.0+0');
    expect(
      AppInfo.fromPlatform(
        appName: ' Template ',
        packageName: 'p',
        version: '1',
        buildNumber: '2',
      ).appName,
      'Template',
    );
  });

  test('AppEnvironment.isProduction', () {
    expect(AppEnvironment.production.isProduction, isTrue);
    expect(AppEnvironment.staging.isProduction, isFalse);
  });
}
