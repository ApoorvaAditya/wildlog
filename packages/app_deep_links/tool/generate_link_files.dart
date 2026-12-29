// Generates the files that make universal links and App Links work, from
// validated inputs. Host them under `https://<your domain>/.well-known/`.
//
// Usage (from the repository root):
//   fvm dart run packages/app_deep_links/tool/generate_link_files.dart \
//     --apple TEAMID10CH:com.example.app \
//     --android com.example.app \
//     --sha256 AA:BB:...:FF [--sha256 ...] \
//     --paths /posts/*,/settings [--out build/link_files]
//
// `--apple` may repeat (one per flavor bundle id). Give `--apple`,
// `--android` or both; Android also needs at least one `--sha256` (the
// signing certificate: `keytool -list -v -keystore <keystore>`; for Play App
// Signing use the app signing key's SHA-256 from the Play Console).
import 'dart:io';

import 'package:app_core/app_core.dart';
import 'package:app_deep_links/src/link_files.dart';
import 'package:fpdart/fpdart.dart';

const String _usage = '''
Usage: fvm dart run packages/app_deep_links/tool/generate_link_files.dart
  --apple TEAMID:bundle.id   (repeatable)
  --android com.example.app
  --sha256 AA:BB:...         (repeatable; required with --android)
  --paths /posts/*,/settings (default: /*)
  --out build/link_files''';

void main(List<String> args) {
  final apple = <String>[];
  final sha = <String>[];
  String? android;
  var paths = '/*';
  var out = 'build/link_files';
  for (var i = 0; i < args.length; i++) {
    if (i + 1 >= args.length) return _fail('${args[i]} needs a value');
    final value = args[i + 1];
    switch (args[i]) {
      case '--apple':
        apple.add(value);
      case '--android':
        android = value;
      case '--sha256':
        sha.add(value);
      case '--paths':
        paths = value;
      case '--out':
        out = value;
      default:
        return _fail('unknown argument "${args[i]}"');
    }
    i++;
  }
  if (apple.isEmpty && android == null) {
    return _fail('give --apple, --android or both');
  }

  final files = <String, String>{};

  final linkPaths = _all(
    paths.split(',').map(LinkPath.create),
    'path',
  ).flatMap((ps) => NonEmptyList.fromList(ps).toEither(() => 'no paths given'));

  if (apple.isNotEmpty) {
    final ids = _all(
      apple.map((a) {
        final parts = a.split(':');
        return parts.length == 2
            ? AppleAppId.create(parts[0], parts[1])
            : left<ValueFailure<String>, AppleAppId>(
                ValueFailure.invalidFormat(failedValue: a),
              );
      }),
      'apple app id',
    ).flatMap((l) => NonEmptyList.fromList(l).toEither(() => 'no apps'));
    final result = ids.flatMap(
      (i) => linkPaths.map((p) => appleSiteAssociation(apps: i, paths: p)),
    );
    switch (result) {
      case Left(:final value):
        return _fail(value);
      case Right(:final value):
        files['apple-app-site-association'] = value;
    }
  }

  if (android != null) {
    final package = AndroidPackageName.create(android)
        .mapLeft((f) => 'invalid android package "$android"');
    final prints = _all(sha.map(CertFingerprint.create), 'sha256').flatMap(
      (l) =>
          NonEmptyList.fromList(l)
              .toEither(() => '--sha256 is required with --android'),
    );
    final result = package.flatMap(
      (p) => prints.map((f) => androidAssetLinks(package: p, fingerprints: f)),
    );
    switch (result) {
      case Left(:final value):
        return _fail(value);
      case Right(:final value):
        files['assetlinks.json'] = value;
    }
  }

  Directory(out).createSync(recursive: true);
  for (final entry in files.entries) {
    File('$out/${entry.key}').writeAsStringSync('${entry.value}\n');
    stdout.writeln('wrote $out/${entry.key}');
  }
}

Either<String, List<T>> _all<T>(
  Iterable<Either<ValueFailure<String>, T>> items,
  String what,
) {
  final out = <T>[];
  for (final item in items) {
    switch (item) {
      case Left(:final value):
        return left('invalid $what: ${value.failedValue}');
      case Right(:final value):
        out.add(value);
    }
  }
  return right(out);
}

void _fail(String message) {
  stderr.writeln('generate_link_files: $message\n\n$_usage');
  exit(64);
}
