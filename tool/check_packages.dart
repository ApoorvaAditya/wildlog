// Runs every package's tests under coverage and fails unless each package
// reaches the required line coverage (default 100).
//
// Usage: fvm dart run tool/check_packages.dart [minimum-percent]
//
// Generated code is excluded, and so is anything between
// `// coverage:ignore-start` and `// coverage:ignore-end` (or marked
// `coverage:ignore-line` / `coverage:ignore-file`). Every ignore needs a
// comment saying why (see AGENTS.md).
import 'dart:io';

Future<void> main(List<String> args) async {
  final minimum = args.isEmpty ? '100' : args.first;
  final dart = Platform.resolvedExecutable;
  const suffix = '/cache/dart-sdk/bin/dart';
  final flutter = dart.endsWith(suffix)
      ? '${dart.substring(0, dart.length - suffix.length)}/flutter'
      : 'flutter';

  final packages =
      Directory('packages').listSync().whereType<Directory>().toList()
        ..sort((a, b) => a.path.compareTo(b.path));
  var failed = false;

  for (final package in packages) {
    final name = package.path.split('/').last;
    final usesFlutter = File('${package.path}/pubspec.yaml')
        .readAsStringSync()
        .contains('sdk: flutter');
    stdout.writeln('\n== $name');

    final tests = usesFlutter
        ? await _run(flutter, ['test', '--coverage'], package.path)
        : await _run(dart, ['test', '--coverage=coverage'], package.path);
    if (tests != 0) {
      failed = true;
      continue;
    }
    if (!usesFlutter) {
      final format = await _run(dart, [
        'run',
        'coverage:format_coverage',
        '--lcov',
        '--in=coverage',
        '--out=coverage/lcov.info',
        '--report-on=lib',
        '--check-ignore',
      ], package.path);
      if (format != 0) {
        failed = true;
        continue;
      }
    }
    final gate = await _run(dart, [
      'run',
      'tool/check_coverage.dart',
      '${package.path}/coverage/lcov.info',
      minimum,
    ], '.');
    if (gate != 0) failed = true;
  }

  if (failed) {
    stderr.writeln('\ncheck_packages: FAILED');
    exit(1);
  }
  stdout.writeln('\ncheck_packages: all packages passed');
}

Future<int> _run(
  String command,
  List<String> arguments,
  String directory,
) async {
  final process = await Process.start(
    command,
    arguments,
    workingDirectory: directory,
    mode: ProcessStartMode.inheritStdio,
  );
  return await process.exitCode;
}
