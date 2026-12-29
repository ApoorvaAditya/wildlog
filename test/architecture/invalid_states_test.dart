// Guards AGENTS.md "make invalid states unrepresentable" by scanning the
// source: a validated type must not gain a public constructor that skips its
// `create`, a `copyWith` that does the same, or hand-written equality.
//
// This is a textual check (the analyzer cannot express it), so it is
// deliberately simple. When it fails, fix the type; extend an allowlist only
// with a reason.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Classes allowed to stay `@immutable`, and why.
const _immutableAllowlist = <String, String>{
  'AppIcon': 'const-only constants; identity is enough',
  'AppSpacing': 'a ThemeExtension: the framework dictates copyWith/lerp',
  'AnalyticsValue': 'variants carry the invariant and stay publicly matchable',
  'ImageSemantics': 'variants carry the invariant and stay publicly matchable',
};

/// Files allowed to define `operator ==` by hand, and why.
const _equalityAllowlist = <String, String>{
  'analytics_event.dart':
      'AnalyticsText/Number/Flag: private constructors, '
      'publicly matchable variants (freezed variants are publicly '
      'constructible)',
};

final _smartConstructor = RegExp(
  r'static\s+(?:Either|Option)<[^;{]*>\s+'
  r'(?:create|fromCode|fromList|parse)\b',
);

// The mark of a type that is only built by its own checks or derivations.
final _privateConstructor = RegExp(r'(?:factory|new)\s+_internal\b');

// A constructor that takes arguments and is not library-private.
final _publicConstructorWithParams = RegExp(
  r'(?:factory|new)\s+(?!_)\w*\s*\(\s*[^)\s]',
);

List<File> _sources() => [
  for (final root in [
    'lib',
    ...Directory('packages').listSync().map((d) => '${d.path}/lib'),
  ])
    if (Directory(root).existsSync())
      for (final f in Directory(root).listSync(recursive: true))
        if (f is File &&
            f.path.endsWith('.dart') &&
            !RegExp(r'\.(g|freezed|config|module)\.dart$').hasMatch(f.path) &&
            !f.path.contains('/l10n/gen/') &&
            !f.path.contains('/build/') &&
            !f.path.contains('/.dart_tool/'))
          f,
];

/// `(name, doc-and-annotations + body)` for every class in [source].
Iterable<(String, String)> _classes(String source) sync* {
  final header = RegExp(
    r'^((?:@\w+(?:\([^)]*\))?\s*|///[^\n]*\n)*)'
    r'(?:abstract |sealed |final |base |interface )*class (\w+)[^{;]*\{',
    multiLine: true,
  );
  for (final m in header.allMatches(source)) {
    var depth = 1;
    var i = m.end;
    while (i < source.length && depth > 0) {
      final c = source[i++];
      if (c == '{') depth++;
      if (c == '}') depth--;
    }
    yield (m[2]!, source.substring(m.start, i));
  }
}

void main() {
  final files = _sources();

  test('the scan finds the source tree (guards against a vacuous pass)', () {
    expect(files.length, greaterThan(100));
  });

  group('validated types (with a smart or a private constructor)', () {
    final validated = <(String, String, String)>[
      for (final f in files)
        for (final (name, text) in _classes(f.readAsStringSync()))
          if (_smartConstructor.hasMatch(text) ||
              _privateConstructor.hasMatch(text))
            (f.path, name, text),
    ];

    test('are found', () {
      expect(validated.length, greaterThan(25));
    });

    test('have no public constructor that takes arguments', () {
      final offenders = [
        for (final (path, name, text) in validated)
          if (_publicConstructorWithParams.hasMatch(text)) '$name ($path)',
      ];
      expect(
        offenders,
        isEmpty,
        reason:
            'A public constructor skips `create`. Make it library-private '
            '(`const factory _internal(...)`).',
      );
    });

    test('do not generate copyWith', () {
      final offenders = [
        for (final (path, name, text) in validated)
          if (text.contains('@freezed') ||
              (text.contains('@Freezed(') && !text.contains('copyWith: false')))
            '$name ($path)',
      ];
      expect(
        offenders,
        isEmpty,
        reason:
            '`copyWith` would let callers skip validation: use '
            '`@Freezed(copyWith: false)`.',
      );
    });
  });

  test('@immutable is only used where documented', () {
    final offenders = <String>[];
    for (final f in files) {
      for (final (name, text) in _classes(f.readAsStringSync())) {
        if (text.startsWith('@immutable') ||
            RegExp(
              '^@immutable',
              multiLine: true,
            ).hasMatch(text.substring(0, text.indexOf('class $name')))) {
          if (!_immutableAllowlist.containsKey(name)) {
            offenders.add('$name (${f.path}): use @freezed');
          }
        }
      }
    }
    expect(offenders, isEmpty);
  });

  test('equality is not written by hand', () {
    final offenders = [
      for (final f in files)
        if (f.readAsStringSync().contains('operator ==') &&
            !_equalityAllowlist.keys.any(f.path.endsWith))
          f.path,
    ];
    expect(offenders, isEmpty, reason: 'Use freezed.');
  });
}
