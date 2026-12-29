// Renames the app: Dart package name, bundle/application id and display
// name, across every platform folder.
//
// Usage:
//   fvm dart run tool/rename_app.dart \
//     --package my_app --bundle-id com.example.myapp --display-name "My App" \
//     [--dry-run]
//
// Every edit is planned before anything is written. If any expected location
// is missing (the project drifted from the template), nothing is changed.
// Afterwards run `fvm flutter pub get` and the checks in AGENTS.md.
import 'dart:io';

import 'package:fpdart/fpdart.dart';

Future<void> main(List<String> args) async {
  final result = _Args.parse(args).flatMap(
    (a) => _currentNames().flatMap(
      (current) => _plan(current, a).map((edits) => (args: a, edits: edits)),
    ),
  );

  switch (result) {
    case Left(value: final error):
      stderr.writeln('rename_app: $error\n\n$_usage');
      exit(64);
    case Right(value: (:final args, :final edits)):
      for (final edit in edits) {
        stdout.writeln('${args.dryRun ? 'would update' : 'update'} $edit');
      }
      if (args.dryRun) return;
      for (final edit in edits) {
        edit.apply();
      }
      _moveMainActivity(args.bundleId);
      // Renamed imports sort differently; re-sort them with the same SDK.
      final fix = Process.runSync(Platform.resolvedExecutable, [
        'fix',
        '--apply',
        '--code=directives_ordering',
      ]);
      stdout
        ..write(fix.stdout)
        ..writeln(
          '\nDone. Next: fvm flutter pub get && fvm dart analyze && '
          'fvm flutter test\nUpdate the user-facing `appTitle` in '
          'lib/l10n/arb/*.arb as well.',
        );
  }
}

const String _usage = '''
Usage: fvm dart run tool/rename_app.dart --package <dart_package_name>
         --bundle-id <reverse.domain.id> --display-name "<Name>" [--dry-run]

  --package       lowercase_with_underscores Dart package name (my_app)
  --bundle-id     2+ dot-separated segments of lowercase letters/digits, each
                  starting with a letter (com.example.myapp). This is the
                  intersection of Android and iOS rules.
  --display-name  Name shown under the icon / in the title bar (My App)''';

// ---------------------------------------------------------------------------
// Validated inputs: invalid names cannot reach the edit plan.
// ---------------------------------------------------------------------------

final class _PackageName {
  const new _(this.value);

  static final RegExp _pattern = RegExp(r'^[a-z][a-z0-9_]*$');

  static Either<String, _PackageName> parse(String raw) =>
      _pattern.hasMatch(raw) && !_dartReserved.contains(raw)
      ? right(_PackageName._(raw))
      : left('invalid --package "$raw" (lowercase_with_underscores)');

  final String value;
}

final class _BundleId {
  const new _(this.segments);

  static final RegExp _segment = RegExp(r'^[a-z][a-z0-9]*$');

  static Either<String, _BundleId> parse(String raw) {
    final segments = raw.split('.');
    final valid =
        segments.length >= 2 &&
        segments.every(
          (s) => _segment.hasMatch(s) && !_javaReserved.contains(s),
        );
    return valid
        ? right(_BundleId._(segments))
        : left(
            'invalid --bundle-id "$raw" (e.g. com.example.myapp: 2+ '
            'segments of lowercase letters/digits, no Java keywords)',
          );
  }

  final List<String> segments;

  String get value => segments.join('.');

  /// Everything but the last segment, used as the company/copyright owner.
  String get organization => segments.sublist(0, segments.length - 1).join('.');
}

final class _DisplayName {
  const new _(this.value);

  static final RegExp _unsafe = RegExp(r'["<>\\&]');

  static Either<String, _DisplayName> parse(String raw) {
    final trimmed = raw.trim();
    return trimmed.isNotEmpty &&
            trimmed.length <= 40 &&
            !_unsafe.hasMatch(trimmed)
        ? right(_DisplayName._(trimmed))
        : left('invalid --display-name "$raw" (1-40 chars, no " < > \\ &)');
  }

  final String value;
}

final class _Args {
  const new _(this.package, this.bundleId, this.displayName, this.dryRun);

  static Either<String, _Args> parse(List<String> args) {
    final values = <String, String>{};
    var dryRun = false;
    for (var i = 0; i < args.length; i++) {
      final arg = args[i];
      if (arg == '--dry-run') {
        dryRun = true;
      } else if (arg.startsWith('--') && i + 1 < args.length) {
        values[arg.substring(2)] = args[++i];
      } else {
        return left('unexpected argument "$arg"');
      }
    }
    Either<String, String> required(String key) =>
        Option.fromNullable(values[key]).toEither(() => 'missing --$key');

    return required('package')
        .flatMap(_PackageName.parse)
        .flatMap(
          (package) => required('bundle-id')
              .flatMap(_BundleId.parse)
              .flatMap(
                (bundleId) => required('display-name')
                    .flatMap(_DisplayName.parse)
                    .map(
                      (display) => _Args._(package, bundleId, display, dryRun),
                    ),
              ),
        );
  }

  final _PackageName package;
  final _BundleId bundleId;
  final _DisplayName displayName;
  final bool dryRun;
}

// ---------------------------------------------------------------------------
// Current names, read from the project so the script can be re-run.
// ---------------------------------------------------------------------------

typedef _Current = ({
  String package,
  String bundleId,
  String organization,
  String displayName,
});

Either<String, _Current> _currentNames() {
  String? capture(String path, RegExp pattern) {
    final file = File(path);
    if (!file.existsSync()) return null;
    return pattern.firstMatch(file.readAsStringSync())?.group(1);
  }

  final package = capture(
    'pubspec.yaml',
    RegExp(r'^name:\s*(\S+)', multiLine: true),
  );
  final bundleId = capture(
    'android/app/build.gradle.kts',
    RegExp(r'applicationId\s*=\s*"([^"]+)"'),
  );
  // The production flavor carries the un-suffixed display name.
  final displayName = capture(
    'flavorizr.yaml',
    RegExp(r'production:\s*\n\s*app:\s*\n\s*name:\s*"([^"]+)"'),
  );
  if (package == null || bundleId == null || displayName == null) {
    return left(
      'run from the repository root (pubspec.yaml, '
      'android/app/build.gradle.kts and flavorizr.yaml must exist)',
    );
  }
  final dot = bundleId.lastIndexOf('.');
  return right((
    package: package,
    bundleId: bundleId,
    organization: dot < 0 ? bundleId : bundleId.substring(0, dot),
    displayName: displayName,
  ));
}

// ---------------------------------------------------------------------------
// The edit plan.
// ---------------------------------------------------------------------------

final class _Edit {
  new(this.path, this.before, this.after);

  final String path;
  final String before;
  final String after;

  void apply() => File(path).writeAsStringSync(after);

  @override
  String toString() => path;
}

/// One replacement rule: every match of `pattern` in `path` is replaced.
/// `required` rules abort the plan when they match nothing.
typedef _Rule = ({
  String path,
  Pattern pattern,
  String Function(Match) replace,
  bool required,
});

_Rule _rule(
  String path,
  Pattern pattern,
  String Function(Match) replace, {
  bool required = true,
}) => (path: path, pattern: pattern, replace: replace, required: required);

Either<String, List<_Edit>> _plan(_Current current, _Args args) {
  final pkg = args.package.value;
  final id = args.bundleId.value;
  final org = args.bundleId.organization;
  final name = args.displayName.value;
  String quoted(String s) => RegExp.escape(s);

  final rules = <_Rule>[
    _rule(
      'pubspec.yaml',
      RegExp('^name: ${quoted(current.package)}\$', multiLine: true),
      (_) => 'name: $pkg',
    ),
    // Android
    _rule(
      'android/app/build.gradle.kts',
      RegExp('(namespace|applicationId) = "${quoted(current.bundleId)}"'),
      (m) => '${m[1]} = "$id"',
    ),
    // Per-flavor ids and names live in flavorizr.gradle.kts (the manifest
    // label is `@string/app_name`, set from there).
    _rule(
      'android/app/flavorizr.gradle.kts',
      RegExp(
        'applicationId = "${quoted(current.bundleId)}'
        r'(\.development|\.staging)?"',
      ),
      (m) => 'applicationId = "$id${m[1] ?? ''}"',
    ),
    _rule(
      'android/app/flavorizr.gradle.kts',
      RegExp('value = "${quoted(current.displayName)}( Dev| Staging)?"'),
      (m) => 'value = "$name${m[1] ?? ''}"',
    ),
    _rule(
      'flavorizr.yaml',
      RegExp(
        '(applicationId|bundleId): "${quoted(current.bundleId)}'
        r'(\.development|\.staging)?"',
      ),
      (m) => '${m[1]}: "$id${m[2] ?? ''}"',
    ),
    _rule(
      'flavorizr.yaml',
      RegExp('name: "${quoted(current.displayName)}( Dev| Staging)?"'),
      (m) => 'name: "$name${m[1] ?? ''}"',
    ),
    // iOS
    _rule(
      'ios/Runner.xcodeproj/project.pbxproj',
      RegExp('PRODUCT_BUNDLE_IDENTIFIER = ${quoted(current.bundleId)}'),
      (_) => 'PRODUCT_BUNDLE_IDENTIFIER = $id',
    ),
    // macOS
    _rule(
      'macos/Runner/Configs/AppInfo.xcconfig',
      RegExp(r'^PRODUCT_NAME = .*$', multiLine: true),
      (_) => 'PRODUCT_NAME = $name',
    ),
    _rule(
      'macos/Runner/Configs/AppInfo.xcconfig',
      RegExp(r'^PRODUCT_BUNDLE_IDENTIFIER = .*$', multiLine: true),
      (_) => 'PRODUCT_BUNDLE_IDENTIFIER = $id',
    ),
    _rule(
      'macos/Runner/Configs/AppInfo.xcconfig',
      current.organization,
      (_) => org,
      required: false,
    ),
    _rule(
      'macos/Runner.xcodeproj/project.pbxproj',
      RegExp('PRODUCT_BUNDLE_IDENTIFIER = ${quoted(current.bundleId)}'),
      (_) => 'PRODUCT_BUNDLE_IDENTIFIER = $id',
      required: false,
    ),
    // Linux
    _rule(
      'linux/CMakeLists.txt',
      RegExp(r'set\(BINARY_NAME "[^"]*"\)'),
      (_) => 'set(BINARY_NAME "$pkg")',
    ),
    _rule(
      'linux/CMakeLists.txt',
      RegExp(r'set\(APPLICATION_ID "[^"]*"\)'),
      (_) => 'set(APPLICATION_ID "$id")',
    ),
    _rule(
      'linux/runner/my_application.cc',
      RegExp(r'(gtk_(?:header_bar|window)_set_title\([a-z_]+, )"[^"]*"'),
      (m) => '${m[1]}"$name"',
    ),
    // Windows
    _rule(
      'windows/CMakeLists.txt',
      RegExp(r'project\([^ ]+ LANGUAGES CXX\)'),
      (_) => 'project($pkg LANGUAGES CXX)',
    ),
    _rule(
      'windows/CMakeLists.txt',
      RegExp(r'set\(BINARY_NAME "[^"]*"\)'),
      (_) => 'set(BINARY_NAME "$pkg")',
    ),
    _rule(
      'windows/runner/main.cpp',
      RegExp(r'window\.Create\(L"[^"]*"'),
      (_) => 'window.Create(L"$name"',
    ),
    _rule(
      'windows/runner/Runner.rc',
      RegExp('VALUE "(FileDescription|ProductName)", "[^"]*"'),
      (m) => 'VALUE "${m[1]}", "$name"',
    ),
    _rule(
      'windows/runner/Runner.rc',
      RegExp('VALUE "InternalName", "[^"]*"'),
      (_) => 'VALUE "InternalName", "$pkg"',
    ),
    _rule(
      'windows/runner/Runner.rc',
      RegExp('VALUE "OriginalFilename", "[^"]*"'),
      (_) => 'VALUE "OriginalFilename", "$pkg.exe"',
    ),
    _rule('windows/runner/Runner.rc', current.organization, (_) => org),
    // Local code generators default to the app's package name.
    _rule(
      'bricks/feature/brick.yaml',
      RegExp('default: ${quoted(current.package)}\$', multiLine: true),
      (_) => 'default: $pkg',
      required: false,
    ),
    // Web
    _rule(
      'web/index.html',
      RegExp('<title>[^<]*</title>'),
      (_) => '<title>$name</title>',
    ),
    _rule(
      'web/index.html',
      RegExp('(name="apple-mobile-web-app-title" content=)"[^"]*"'),
      (m) => '${m[1]}"$name"',
    ),
    _rule(
      'web/manifest.json',
      RegExp('"(name|short_name)": "[^"]*"'),
      (m) => '"${m[1]}": "$name"',
    ),
  ];

  // Per-flavor display names (iOS and macOS xcconfigs).
  for (final dir in ['ios/Flutter', 'macos/Runner/Configs']) {
    final root = Directory(dir);
    if (!root.existsSync()) continue;
    for (final entity in root.listSync()) {
      if (entity is File &&
          RegExp(
            '/(development|staging|production)(Debug|Profile|Release)'
            r'\.xcconfig$',
          ).hasMatch(entity.path)) {
        rules.add(
          _rule(
            entity.path,
            RegExp(
              '^(BUNDLE_NAME|BUNDLE_DISPLAY_NAME)='
              '${quoted(current.displayName)}( Dev| Staging)?\$',
              multiLine: true,
            ),
            (m) => '${m[1]}=$name${m[2] ?? ''}',
          ),
        );
      }
    }
  }

  // Dart imports of the package itself, in every hand-written and generated
  // file outside packages/ (those are separate packages).
  for (final dir in ['lib', 'test', 'integration_test', 'tool']) {
    final root = Directory(dir);
    if (!root.existsSync()) continue;
    for (final entity in root.listSync(recursive: true)) {
      if (entity is File && entity.path.endsWith('.dart')) {
        rules.add(
          _rule(
            entity.path,
            'package:${current.package}/',
            (_) => 'package:$pkg/',
            required: false,
          ),
        );
      }
    }
  }

  final contents = <String, String>{};
  final missing = <String>[];
  for (final rule in rules) {
    final file = File(rule.path);
    if (!file.existsSync()) {
      if (rule.required) missing.add('${rule.path} (file not found)');
      continue;
    }
    final before = contents[rule.path] ?? file.readAsStringSync();
    if (rule.pattern.allMatches(before).isEmpty) {
      if (rule.required) missing.add('${rule.path}: ${rule.pattern}');
      contents[rule.path] = before;
      continue;
    }
    contents[rule.path] = before.replaceAllMapped(rule.pattern, rule.replace);
  }
  if (missing.isNotEmpty) {
    return left(
      'nothing changed; expected locations not found:\n  '
      '${missing.join('\n  ')}',
    );
  }

  return right([
    for (final MapEntry(key: path, value: after) in contents.entries)
      if (File(path).readAsStringSync() != after)
        _Edit(path, File(path).readAsStringSync(), after),
  ]);
}

/// Moves `MainActivity.kt` to the directory matching the new package and
/// updates its `package` declaration.
void _moveMainActivity(_BundleId bundleId) {
  final kotlinRoot = Directory('android/app/src/main/kotlin');
  if (!kotlinRoot.existsSync()) return;
  final activity = kotlinRoot
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('MainActivity.kt'))
      .firstOrNull;
  if (activity == null) return;

  final target = File(
    [kotlinRoot.path, ...bundleId.segments, 'MainActivity.kt'].join('/'),
  );
  final source = activity.readAsStringSync().replaceFirst(
    RegExp(r'^package .*$', multiLine: true),
    'package ${bundleId.value}',
  );
  target.parent.createSync(recursive: true);
  target.writeAsStringSync(source);
  if (activity.absolute.path != target.absolute.path) {
    activity.deleteSync();
    // Remove now-empty directories left behind.
    var dir = activity.parent;
    while (dir.path != kotlinRoot.path && dir.listSync().isEmpty) {
      dir.deleteSync();
      dir = dir.parent;
    }
  }
  stdout.writeln('update ${target.path}');
}

const Set<String> _dartReserved = {
  'abstract', 'as', 'assert', 'async', 'await', 'base', 'break', 'case',
  'catch', 'class', 'const', 'continue', 'covariant', 'default', 'deferred',
  'do', 'dynamic', 'else', 'enum', 'export', 'extends', 'extension',
  'external', 'factory', 'false', 'final', 'finally', 'for', 'function',
  'get', 'hide', 'if', 'implements', 'import', 'in', 'interface', 'is',
  'late', 'library', 'mixin', 'new', 'null', 'of', 'on', 'operator', 'part',
  'required', 'rethrow', 'return', 'sealed', 'set', 'show', 'static',
  'super', 'switch', 'sync', 'this', 'throw', 'true', 'try', 'type',
  'typedef', 'var', 'void', 'when', 'while', 'with', 'yield',
  // Names that would shadow packages the app depends on.
  'flutter', 'test', 'app_core',
};

const Set<String> _javaReserved = {
  'abstract',
  'assert',
  'boolean',
  'break',
  'byte',
  'case',
  'catch',
  'char',
  'class',
  'const',
  'continue',
  'default',
  'do',
  'double',
  'else',
  'enum',
  'extends',
  'final',
  'finally',
  'float',
  'for',
  'goto',
  'if',
  'implements',
  'import',
  'instanceof',
  'int',
  'interface',
  'long',
  'native',
  'new',
  'package',
  'private',
  'protected',
  'public',
  'return',
  'short',
  'static',
  'strictfp',
  'super',
  'switch',
  'synchronized',
  'this',
  'throw',
  'throws',
  'transient',
  'try',
  'void',
  'volatile',
  'while',
  'true',
  'false',
  'null',
};
