// Fails unless a release tag matches the app version in pubspec.yaml, so a
// tag can never publish a build with a different version.
//
// Usage: fvm dart run tool/check_release_version.dart v1.2.3
//   pubspec.yaml `version: 1.2.3+45`  ->  the tag must be `v1.2.3`.
import 'dart:io';

import 'package:fpdart/fpdart.dart';

void main(List<String> args) {
  if (args.length != 1) {
    stderr.writeln(
      'usage: check_release_version.dart v<major>.<minor>.<patch>',
    );
    exit(64);
  }
  switch (check(args.single, File('pubspec.yaml').readAsStringSync())) {
    case Left(:final value):
      stderr.writeln('check_release_version: $value');
      exit(1);
    case Right(:final value):
      stdout.writeln('release $value matches pubspec.yaml');
  }
}

/// `Right(version)` when [tag] is `v<version>` and [pubspec] declares that
/// same `<version>` (a `+build` suffix there is ignored).
Either<String, String> check(String tag, String pubspec) {
  final tagMatch = RegExp(r'^v(\d+\.\d+\.\d+)$').firstMatch(tag);
  if (tagMatch == null) {
    return left('tag "$tag" is not of the form v<major>.<minor>.<patch>');
  }
  final declared = RegExp(
    r'^version:\s*(\d+\.\d+\.\d+)(\+\d+)?\s*$',
    multiLine: true,
  ).firstMatch(pubspec);
  if (declared == null) return left('pubspec.yaml has no readable version');
  final tagged = tagMatch[1]!;
  return declared[1] == tagged
      ? right(tagged)
      : left('tag is $tagged but pubspec.yaml says ${declared[1]}');
}
