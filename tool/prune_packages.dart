// Removes the optional packages an app does not use, so a new app made from
// the template does not carry dead code, dependencies or documentation.
//
// Usage:
//   fvm dart run tool/prune_packages.dart --keep app_analytics,app_update
//   fvm dart run tool/prune_packages.dart --remove app_desktop_shell
//   fvm dart run tool/prune_packages.dart --list
//   (add --dry-run to see the plan without changing anything)
//
// `--keep` removes every optional package except the named ones; `--remove`
// removes only the named ones. `app_core` is the shared kernel and is never
// removed. A package that the app (`lib/`, `pubspec.yaml`, `test/`) or a
// package that stays still uses is refused, with the reason: remove that
// usage first. Everything is planned before anything is changed.
//
// Afterwards run `fvm flutter pub get` and the checks in AGENTS.md.
import 'dart:io';

import 'package:fpdart/fpdart.dart';

const String _core = 'app_core';

Future<void> main(List<String> args) async {
  final result = _Args.parse(args).flatMap(_plan);
  switch (result) {
    case Left(value: final error):
      stderr.writeln('prune_packages: $error\n\n$_usage');
      exit(64);
    case Right(value: (:final args, :final plan)):
      stdout
        ..writeln('keep:   ${plan.keep.join(', ')}')
        ..writeln(
          'remove: ${plan.remove.isEmpty ? '-' : plan.remove.join(', ')}',
        );
      if (args.list || plan.remove.isEmpty || args.dryRun) return;
      _apply(plan);
      stdout.writeln('\nDone. Now run `fvm flutter pub get` and the checks.');
  }
}

const String _usage = '''
Usage: fvm dart run tool/prune_packages.dart
  --keep a,b      keep only these optional packages (and app_core)
  --remove a,b    remove only these packages
  --list          show the optional packages and exit
  --dry-run       show the plan, change nothing''';

final class _Args {
  const new({
    required this.keep,
    required this.remove,
    required this.dryRun,
    required this.list,
  });

  final Option<Set<String>> keep;
  final Option<Set<String>> remove;
  final bool dryRun;
  final bool list;

  static Either<String, _Args> parse(List<String> args) {
    Option<Set<String>> keep = const None();
    Option<Set<String>> remove = const None();
    var dryRun = false;
    var list = false;
    for (var i = 0; i < args.length; i++) {
      switch (args[i]) {
        case '--dry-run':
          dryRun = true;
        case '--list':
          list = true;
        case '--keep' || '--remove':
          if (i + 1 >= args.length) return left('${args[i]} needs a value');
          final names = args[++i]
              .split(',')
              .map((n) => n.trim())
              .where((n) => n.isNotEmpty)
              .toSet();
          if (args[i - 1] == '--keep') {
            keep = Some(names);
          } else {
            remove = Some(names);
          }
        default:
          return left('unknown argument "${args[i]}"');
      }
    }
    if (!list && keep.isNone() == remove.isNone()) {
      return left('give exactly one of --keep or --remove');
    }
    return right(_Args(keep: keep, remove: remove, dryRun: dryRun, list: list));
  }
}

final class _Plan {
  const new({required this.keep, required this.remove});

  final List<String> keep;
  final List<String> remove;
}

Either<String, ({_Args args, _Plan plan})> _plan(_Args args) {
  final packagesDir = Directory('packages');
  if (!packagesDir.existsSync() || !File('pubspec.yaml').existsSync()) {
    return left('run this from the repository root');
  }
  final all =
      packagesDir
          .listSync()
          .whereType<Directory>()
          .map((d) => d.path.split('/').last)
          .where((n) => n != _core)
          .toList()
        ..sort();

  if (args.list) {
    stdout.writeln('optional packages:\n  ${all.join('\n  ')}');
    return right((args: args, plan: _Plan(keep: all, remove: const [])));
  }

  final requested = args.keep.getOrElse(() => args.remove.getOrElse(() => {}));
  if (requested.contains(_core)) {
    return left('$_core is the shared kernel: it is always kept');
  }
  final unknown = requested.where((n) => !all.contains(n)).toList();
  if (unknown.isNotEmpty) {
    return left(
      'unknown package(s): ${unknown.join(', ')}\nknown: ${all.join(', ')}',
    );
  }

  final remove = args.keep.isSome()
      ? all.where((n) => !requested.contains(n)).toList()
      : all.where(requested.contains).toList();
  final keep = all.where((n) => !remove.contains(n)).toList();

  final blockers = _usages(remove, keep);
  if (blockers.isNotEmpty) {
    return left(
      'still in use, remove the usage first:\n  ${blockers.join('\n  ')}',
    );
  }
  return right((args: args, plan: _Plan(keep: keep, remove: remove)));
}

/// Where a package that would be removed is still used.
List<String> _usages(List<String> remove, List<String> keep) {
  final found = <String>[];
  final files = [
    for (final root in ['lib', 'test', 'integration_test'])
      if (Directory(root).existsSync())
        ...Directory(root)
            .listSync(recursive: true)
            .whereType<File>()
            .where((f) => f.path.endsWith('.dart')),
    for (final name in keep) File('packages/$name/pubspec.yaml'),
    for (final name in keep)
      ...Directory('packages/$name/lib')
          .listSync(recursive: true)
          .whereType<File>()
          .where((f) => f.path.endsWith('.dart')),
  ];
  for (final file in files) {
    final text = file.readAsStringSync();
    for (final name in remove) {
      if (text.contains('package:$name/') || text.contains('$name:\n')) {
        found.add('$name is used by ${file.path}');
      }
    }
  }
  // The app's own pubspec depends on it.
  final root = File('pubspec.yaml').readAsStringSync();
  final dependencies =
      RegExp(
        r'^dependencies:\n((?:[ ]{2}.*\n|\n)*)',
        multiLine: true,
      ).firstMatch(root)?[1] ??
      '';
  for (final name in remove) {
    if (RegExp('^  $name:', multiLine: true).hasMatch(dependencies)) {
      found.add('$name is a dependency in pubspec.yaml');
    }
  }
  return found..sort();
}

void _apply(_Plan plan) {
  var pubspec = File('pubspec.yaml').readAsStringSync();
  var readme = File('README.md').existsSync()
      ? File('README.md').readAsStringSync()
      : '';
  for (final name in plan.remove) {
    pubspec = pubspec.replaceAll('  - packages/$name\n', '');
    readme = readme.replaceAll(
      RegExp(
        '^\\| \\[`$name`\\]\\(packages/$name\\) \\|.*\\n',
        multiLine: true,
      ),
      '',
    );
    Directory('packages/$name').deleteSync(recursive: true);
    stdout.writeln('removed packages/$name');
  }
  File('pubspec.yaml').writeAsStringSync(pubspec);
  if (readme.isNotEmpty) File('README.md').writeAsStringSync(readme);
}
