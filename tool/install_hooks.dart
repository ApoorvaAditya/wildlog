// Points git at the repository's hooks (`.githooks/`), so the pre-commit
// check (format + analyze) runs before every commit in this clone.
//
// Usage: fvm dart run tool/install_hooks.dart
//
// It changes this clone's local git config only (`core.hooksPath`); nothing is
// installed globally. Undo with `git config --unset core.hooksPath`.
import 'dart:io';

Future<void> main() async {
  if (!File('.githooks/pre-commit').existsSync()) {
    stderr.writeln('Run this from the repository root.');
    exit(1);
  }
  final result = await Process.run('git', [
    'config',
    'core.hooksPath',
    '.githooks',
  ]);
  if (result.exitCode != 0) {
    stderr.writeln('git config failed: ${result.stderr}');
    exit(result.exitCode);
  }
  stdout.writeln(
    'Hooks enabled: .githooks/pre-commit runs before each commit.',
  );
}
