import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'link_files.freezed.dart';

/// An iOS/macOS app identifier `TEAMID.bundle.id`: a 10-character uppercase
/// team id and a bundle id with at least one dot.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class AppleAppId with _$AppleAppId {
  const new _();

  const factory _internal(String value) = _AppleAppId;

  static final RegExp _team = RegExp(r'^[A-Z0-9]{10}$');
  static final RegExp _bundle = RegExp(r'^[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)+$');

  /// Validates [teamId] and [bundleId].
  static Either<ValueFailure<String>, AppleAppId> create(
    String teamId,
    String bundleId,
  ) {
    if (!_team.hasMatch(teamId)) {
      return left(ValueFailure.invalidFormat(failedValue: teamId));
    }
    if (!_bundle.hasMatch(bundleId) || bundleId.length > 155) {
      return left(ValueFailure.invalidFormat(failedValue: bundleId));
    }
    return right(AppleAppId._internal('$teamId.$bundleId'));
  }
}

/// A link path pattern the app handles, starting with `/` and with no
/// spaces; `*` matches any run of characters (`/posts/*`).
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class LinkPath with _$LinkPath {
  const new _();

  const factory _internal(String value) = _LinkPath;

  static final RegExp _pattern = RegExp(r'^/[A-Za-z0-9\-._~%/*]*$');

  /// Validates [input] (at most 200 characters).
  static Either<ValueFailure<String>, LinkPath> create(String input) =>
      input.length <= 200 && _pattern.hasMatch(input)
      ? right(LinkPath._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));
}

/// An Android signing certificate fingerprint: 32 bytes of uppercase hex
/// separated by colons (`keytool -list -v` prints it as SHA256).
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class CertFingerprint with _$CertFingerprint {
  const new _();

  const factory _internal(String value) = _CertFingerprint;

  static final RegExp _pattern = RegExp(r'^([0-9A-F]{2}:){31}[0-9A-F]{2}$');

  /// Validates [input] (case is normalised to uppercase).
  static Either<ValueFailure<String>, CertFingerprint> create(String input) {
    final upper = input.trim().toUpperCase();
    return _pattern.hasMatch(upper)
        ? right(CertFingerprint._internal(upper))
        : left(ValueFailure.invalidFormat(failedValue: input));
  }
}

/// An Android application id (`com.example.app`): lowercase dotted segments.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class AndroidPackageName with _$AndroidPackageName {
  const new _();

  const factory _internal(String value) = _AndroidPackageName;

  static final RegExp _pattern = RegExp(
    r'^[a-z][a-z0-9_]*(\.[a-z][a-z0-9_]*)+$',
  );

  /// Validates [input].
  static Either<ValueFailure<String>, AndroidPackageName> create(
    String input,
  ) => _pattern.hasMatch(input)
      ? right(AndroidPackageName._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));
}

const JsonEncoder _pretty = JsonEncoder.withIndent('  ');

/// The `apple-app-site-association` file for iOS and macOS universal links.
/// Host it at `https://<domain>/.well-known/apple-app-site-association`, with
/// no redirect and `application/json`.
String appleSiteAssociation({
  required NonEmptyList<AppleAppId> apps,
  required NonEmptyList<LinkPath> paths,
}) => _pretty.convert({
  'applinks': {
    'details': [
      {
        'appIDs': [for (final app in apps.items) app.value],
        'components': [
          for (final path in paths.items) {'/': path.value},
        ],
      },
    ],
  },
});

/// The `assetlinks.json` file for Android App Links. Host it at
/// `https://<domain>/.well-known/assetlinks.json`.
String androidAssetLinks({
  required AndroidPackageName package,
  required NonEmptyList<CertFingerprint> fingerprints,
}) => _pretty.convert([
  {
    'relation': ['delegate_permission/common.handle_all_urls'],
    'target': {
      'namespace': 'android_app',
      'package_name': package.value,
      'sha256_cert_fingerprints': [for (final f in fingerprints.items) f.value],
    },
  },
]);
