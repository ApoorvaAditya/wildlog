// Builds a release with the hardening a store build needs: native flavor,
// the environment's config file, obfuscation and split debug info.
//
// Usage:
//   fvm dart run tool/build_release.dart --target macos --env production
//
// Targets: apk, appbundle, ios, ipa, macos, web, linux, windows.
//
// Obfuscated stack traces are unreadable without the symbols this build
// writes to build/symbols/<env>/<target>. With SENTRY_AUTH_TOKEN (plus
// SENTRY_ORG and SENTRY_PROJECT, and SENTRY_URL for self-hosted) set, the
// script uploads them with sentry_dart_plugin under the same release name
// the app reports (`<bundle id>@<version>+<build>`).
//
// Android release builds additionally need android/key.properties; iOS builds
// are produced with --no-codesign (sign in Xcode/CI), or signed with the
// `ipa` target.
import 'dart:io';

import 'package:fpdart/fpdart.dart';

/// What to build. A closed set, so an unknown target cannot be requested.
enum _Target {
  apk('apk', hasFlavor: true, obfuscates: true),
  appbundle('appbundle', hasFlavor: true, obfuscates: true),
  ios('ios', hasFlavor: true, obfuscates: true, extra: ['--no-codesign']),
  // A signed .ipa for the stores; needs ios/ExportOptions.plist and the
  // signing certificate and profile installed (see docs/releasing.md).
  ipa(
    'ipa',
    hasFlavor: true,
    obfuscates: true,
    extra: ['--export-options-plist=ios/ExportOptions.plist'],
  ),
  macos('macos', hasFlavor: true, obfuscates: true),
  web('web', hasFlavor: false, obfuscates: false),
  linux('linux', hasFlavor: false, obfuscates: true),
  windows('windows', hasFlavor: false, obfuscates: true);

  new(
    this.flutterCommand, {
    required this.hasFlavor,
    required this.obfuscates,
    this.extra = const [],
  });

  /// The `flutter build <command>` argument.
  final String flutterCommand;

  /// Whether Flutter supports `--flavor` for this target.
  final bool hasFlavor;

  /// Whether `--obfuscate` applies (web is minified instead).
  final bool obfuscates;

  /// Target-specific flags.
  final List<String> extra;
}

/// Same names as `AppEnvironment`, the flavors and `config/<env>.json`.
enum _Env { development, staging, production }

Future<void> main(List<String> args) async {
  final parsed = _parse(args);
  switch (parsed) {
    case Left(value: final error):
      stderr.writeln('build_release: $error\n\n$_usage');
      exit(64);
    case Right(value: (:final target, :final env)):
      exit(await _run(target, env));
  }
}

const String _usage = '''
Usage: fvm dart run tool/build_release.dart --target <t> --env <e>
  --target  apk | appbundle | ios | ipa | macos | web | linux | windows
  --env     development | staging | production''';

Either<String, ({_Target target, _Env env})> _parse(List<String> args) {
  if (args.length != 4) return left('expected --target and --env');
  final values = <String, String>{};
  for (var i = 0; i < args.length; i += 2) {
    if (!args[i].startsWith('--')) return left('unexpected "${args[i]}"');
    values[args[i].substring(2)] = args[i + 1];
  }
  return Option.fromNullable(_Target.values.asNameMap()[values['target']])
      .toEither(() => 'unknown --target "${values['target']}"')
      .flatMap(
        (target) =>
            Option.fromNullable(_Env.values.asNameMap()[values['env']])
                .toEither(() => 'unknown --env "${values['env']}"')
                .map((env) => (target: target, env: env)),
      );
}

Future<int> _run(_Target target, _Env env) async {
  final config = 'config/${env.name}.json';
  if (!File(config).existsSync()) {
    stderr.writeln('build_release: $config not found');
    return 66;
  }

  final symbols = 'build/symbols/${env.name}/${target.name}';
  final build = await _flutter([
    'build',
    target.flutterCommand,
    '--release',
    if (target.hasFlavor) ...['--flavor', env.name],
    '--dart-define-from-file=$config',
    if (target.obfuscates) ...['--obfuscate', '--split-debug-info=$symbols'],
    ...target.extra,
  ]);
  if (build != 0) return build;

  if (!target.obfuscates) return 0;
  stdout.writeln('\nSymbols written to $symbols');
  return await _uploadSymbols(target, env, symbols);
}

Future<int> _uploadSymbols(_Target target, _Env env, String symbols) async {
  final token = Platform.environment['SENTRY_AUTH_TOKEN'];
  if (token == null || token.isEmpty) {
    stdout.writeln(
      'SENTRY_AUTH_TOKEN not set: keep $symbols (without it crash reports '
      'from this build cannot be symbolicated) and upload later with '
      '`SENTRY_RELEASE=<bundle id>@<version>+<build> '
      'fvm dart run sentry_dart_plugin`.',
    );
    return 0;
  }
  final release = _releaseName(target, env);
  if (release == null) {
    stderr.writeln('build_release: cannot determine the release name');
    return 70;
  }
  stdout.writeln('Uploading symbols for release $release');
  final upload = await Process.start(
    Platform.resolvedExecutable,
    ['run', 'sentry_dart_plugin', '--release', release],
    mode: ProcessStartMode.inheritStdio,
    environment: {'SENTRY_RELEASE': release},
  );
  return await upload.exitCode;
}

/// `<bundle id>@<version>+<build>`: the release the app reports to Sentry
/// (`AppInfo.release`), from `flavorizr.yaml` and `pubspec.yaml`.
String? _releaseName(_Target target, _Env env) {
  final version = RegExp(
    r'^version:\s*(\S+)',
    multiLine: true,
  ).firstMatch(File('pubspec.yaml').readAsStringSync())?.group(1);
  final flavors = File('flavorizr.yaml').readAsStringSync();
  final bundleId = RegExp('${env.name}:[\\s\\S]*?bundleId: "([^"]+)"')
      .firstMatch(flavors)
      ?.group(1);
  return version == null || bundleId == null ? null : '$bundleId@$version';
}

/// Runs the Flutter tool that matches the Dart SDK running this script.
Future<int> _flutter(List<String> arguments) async {
  final dart = Platform.resolvedExecutable;
  const suffix = '/cache/dart-sdk/bin/dart';
  final flutter = dart.endsWith(suffix)
      ? '${dart.substring(0, dart.length - suffix.length)}/flutter'
      : 'flutter';
  stdout.writeln('\$ flutter ${arguments.join(' ')}');
  final process = await Process.start(
    flutter,
    arguments,
    mode: ProcessStartMode.inheritStdio,
  );
  return await process.exitCode;
}
