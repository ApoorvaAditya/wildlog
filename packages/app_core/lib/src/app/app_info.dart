import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_info.freezed.dart';

/// Identity and version of the running app binary.
///
/// All four parts are non-blank: platforms sometimes report an empty name or
/// build number (web, unusual embedders), and a blank part would produce a
/// meaningless release identifier, so [AppInfo.fromPlatform] replaces blanks
/// with a placeholder instead.
///
/// `copyWith` is disabled: it would let callers skip that normalization.
@Freezed(copyWith: false)
abstract class AppInfo with _$AppInfo {
  const new _();

  const factory _internal({
    required String appName,
    required String packageName,
    required String version,
    required String buildNumber,
  }) = _AppInfo;

  /// Trims each part and substitutes a placeholder for a blank one, so the
  /// result is always complete and never throws.
  // A static method, not a second factory: freezed would treat a second
  // factory as another union case.
  // ignore: prefer_constructors_over_static_methods
  static AppInfo fromPlatform({
    required String appName,
    required String packageName,
    required String version,
    required String buildNumber,
  }) => AppInfo._internal(
    appName: _orElse(appName, 'App'),
    packageName: _orElse(packageName, 'unknown'),
    version: _orElse(version, '0.0.0'),
    buildNumber: _orElse(buildNumber, '0'),
  );

  static String _orElse(String value, String placeholder) {
    final trimmed = value.trim();
    return trimmed.isEmpty ? placeholder : trimmed;
  }

  /// `<packageName>@<version>+<buildNumber>`, the release identifier used
  /// by crash reporting.
  String get release => '$packageName@$version+$buildNumber';
}
