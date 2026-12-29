// Guards AGENTS.md "Footguns the compiler cannot see" by scanning the
// source. Each rule says what goes wrong and what to do instead. When a rule
// fails, fix the code; extend an allowlist only with a reason that explains
// why the pattern is safe *there*.
//
// Complements `invalid_states_test.dart` (shape of types) and the analyzer
// configuration in `analysis/strict.yaml` (what the linter can express).
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// One source file with comments blanked out, so a pattern is only matched in
/// code.
class _Source {
  new(this.path)
    : text = File(path).readAsStringSync(),
      code = _stripComments(File(path).readAsStringSync());

  final String path;
  final String text;
  final String code;

  /// Path inside `lib/` (or `packages/<name>/lib/`), for allowlist keys.
  String get key => path;

  bool inDir(String segment) => path.contains('/$segment/');
}

/// Blanks `//` comments (keeping line structure) and string contents that
/// look like comments are left alone: good enough for pattern scans.
String _stripComments(String source) => source
    .split('\n')
    .map((line) {
      final trimmed = line.trimLeft();
      if (trimmed.startsWith('//')) return '';
      final i = line.indexOf(RegExp(r'\s//'));
      return i == -1 ? line : line.substring(0, i);
    })
    .join('\n');

List<_Source> _sources({required bool tests}) {
  final roots = tests
      ? [
          'test',
          ...Directory('packages').listSync().map((d) => '${d.path}/test'),
        ]
      : [
          'lib',
          ...Directory('packages').listSync().map((d) => '${d.path}/lib'),
        ];
  return [
    for (final root in roots)
      if (Directory(root).existsSync())
        for (final f in Directory(root).listSync(recursive: true))
          if (f is File &&
              f.path.endsWith('.dart') &&
              !RegExp(r'\.(g|freezed|config|module)\.dart$').hasMatch(f.path) &&
              !f.path.contains('/l10n/gen/') &&
              !f.path.contains('/build/') &&
              !f.path.contains('/.dart_tool/'))
            _Source(f.path),
  ];
}

/// Every line of [sources] matching [pattern] that is not allowed, as
/// `path:line: text`. [allowed] maps a path suffix to the reason it is safe.
List<String> _offenders(
  List<_Source> sources,
  RegExp pattern, {
  Map<String, String> allowed = const {},
  bool Function(_Source)? only,
}) {
  final out = <String>[];
  for (final s in sources) {
    if (only != null && !only(s)) continue;
    if (allowed.keys.any(s.path.endsWith)) continue;
    final lines = s.code.split('\n');
    for (var i = 0; i < lines.length; i++) {
      if (pattern.hasMatch(lines[i])) {
        out.add('${s.path}:${i + 1}: ${lines[i].trim()}');
      }
    }
  }
  return out;
}

void _expectNone(List<String> offenders, String why) =>
    expect(offenders, isEmpty, reason: why);

void main() {
  final lib = _sources(tests: false);

  test('the scan finds the source tree (guards against a vacuous pass)', () {
    expect(lib.length, greaterThan(150));
  });

  group('lifecycle: hooks, not hand-written disposal', () {
    test('no StatefulWidget or State', () {
      _expectNone(
        _offenders(lib, RegExp(r'extends\s+(StatefulWidget|State<)')),
        'Use a HookWidget (flutter_hooks): useState, useEffect, '
        'useAnimationController, ... They dispose for you, so a controller '
        'cannot be forgotten or disposed twice.',
      );
    });

    test('no controller or focus node created by hand', () {
      _expectNone(
        _offenders(
          lib,
          RegExp(
            r'\b(AnimationController|TextEditingController|ScrollController|'
            'PageController|TabController|FocusNode|FocusScopeNode|'
            r'ValueNotifier)\s*\(',
          ),
        ),
        'Use the matching hook (useAnimationController, '
        'useTextEditingController, useScrollController, useFocusNode, '
        'useState): it is created once and disposed with the widget.',
      );
    });
  });

  group('errors are values', () {
    test('nothing throws', () {
      _expectNone(
        _offenders(
          lib,
          RegExp(r'\bthrow\b'),
          allowed: const {
            'hive_key_value_storage_factory.dart':
                'typestate: a store that cannot be brought to its schema is '
                'never handed out; thrown before runApp and shown by '
                'StartupErrorApp',
            'posts_repository_impl.dart':
                'a literal cache key that is invalid is a programmer error '
                'found by the first test run, never by a user',
          },
        ),
        'Return an Either/Option instead of throwing. Only code that runs '
        'before runApp may refuse to continue (typestate).',
      );
    });

    test('no `!` null assertions', () {
      _expectNone(
        _offenders(lib, RegExp(r'(?<!\bis)(?<=[\w)\]])!(?=[.,;)\s\]])(?!=)')),
        'Model absence with Option, or pattern-match: `!` is a crash waiting '
        'for the case nobody thought of.',
      );
    });

    test('no `as` casts', () {
      _expectNone(
        _offenders(
          lib,
          RegExp(r'^(?!\s*(?:import|export)\b).*[\w)\]>?]\s+as\s+[\w(]'),
        ),
        'Pattern-match with `switch`/`case` (or decodeJsonObject / '
        'decodeJsonModel for JSON): a failed cast throws.',
      );
    });

    test('`late` only for typestate subscriptions', () {
      _expectNone(
        _offenders(
          lib,
          RegExp(r'\blate\b'),
          allowed: const {
            'app_lock.dart':
                'late final subscription set right after the '
                'private constructor, inside the only factory',
            'store_purchase_service.dart': 'same: set by `startWith`',
            'supabase_auth_service.dart': 'same: set by `startWith`',
            'flutter_app_lifecycle.dart': 'same: set by the factory',
            'session_data_cleaner.dart':
                'late final subscription set in the constructor body',
            'stream_refresh_listenable.dart':
                'late final subscription set in the constructor body',
          },
        ),
        'A `late` field that is read before it is set throws. Pass the value '
        'to the constructor, or make the type a typestate.',
      );
    });

    test('`void` is never a success value: use Unit', () {
      _expectNone(
        _offenders(
          lib,
          RegExp(r'\b(Either|Option|TaskEither|Task)<[^;{]*\bvoid\b'),
        ),
        'Use `Unit` (`right(unit)`): `void` cannot be matched, compared or '
        'stored.',
      );
    });

    test('every Either-returning interface method is @useResult', () {
      final offenders = <String>[];
      final iface = RegExp(r'abstract interface class \w+[^{;]*\{');
      for (final s in lib) {
        for (final m in iface.allMatches(s.code)) {
          var depth = 1;
          var i = m.end;
          while (i < s.code.length && depth > 0) {
            final c = s.code[i++];
            if (c == '{') depth++;
            if (c == '}') depth--;
          }
          final body = s.code.substring(m.end, i - 1);
          final member = RegExp(
            r'((?:@\w+\s*)*)(?:Future<)?Either<[^;{=]*?\)\s*;',
            dotAll: true,
          );
          for (final d in member.allMatches(body)) {
            if (!d[1]!.contains('@useResult')) {
              offenders.add('${s.path}: ${d[0]!.split('\n').first.trim()}');
            }
          }
        }
      }
      _expectNone(
        offenders,
        'Annotate with @useResult (package:meta), so a call that drops the '
        'Either is an analyzer error. To ignore one on purpose write '
        '`final _ = await call();` and say why.',
      );
    });
  });

  group('boundaries', () {
    test('JSON is decoded in one place', () {
      _expectNone(
        _offenders(
          lib,
          RegExp(r'\bjsonDecode\s*\('),
          allowed: const {
            'json_decode.dart': 'the helper every other file uses',
          },
        ),
        'Use decodeJsonObject / decodeJsonList / decodeJsonModel: they return '
        'an Option instead of throwing.',
      );
    });

    test('dart:io stays out of shared and UI code (it breaks web)', () {
      _expectNone(
        _offenders(
          lib,
          RegExp(r'''import\s+['"]dart:io['"]'''),
          allowed: const {
            'file_picker_service.dart': 'files are the point; web is handled',
          },
        ),
        'Go through an interface (app_file_access, app_url, ...), so the app '
        'still builds for web.',
      );
    });

    test('time comes from an injected Clock', () {
      _expectNone(
        _offenders(
          lib,
          RegExp(r'DateTime\.now\b'),
          allowed: const {
            'clock.dart':
                'SystemClock: the one place that reads the wall clock',
          },
        ),
        'Take a `Clock` (app_core), so tests control time and nothing reads '
        'the wall clock behind them. Tests use FakeClock.',
      );
    });

    test('randomness comes from an injected RandomSource', () {
      _expectNone(
        _offenders(
          lib,
          RegExp(r'\bRandom(\.secure)?\s*\('),
          allowed: const {
            'random_source.dart': 'SecureRandomSource: the one place',
          },
        ),
        'Take a `RandomSource` or an `IdGenerator` (app_core).',
      );
    });

    test('no debugPrint or print', () {
      _expectNone(
        _offenders(lib, RegExp(r'\b(debugPrint|print)\s*\(')),
        'Log through AppLogger (it also reports to the crash reporter).',
      );
    });

    test('injected services are registered as their interface', () {
      // A class registered as itself has no interface: `@injectable` is only
      // for blocs and use cases (which implement `UseCase`).
      final bare = RegExp(
        r'@(?:lazySingleton|singleton|injectable|LazySingleton\(\)|'
        r'Singleton\(\)|Injectable\(\))\s*'
        r'(?:@\w+(?:\([^)]*\))?\s*)*'
        r'(?:abstract |final |base )*class\s+(\w+)([^{]*)\{',
      );
      const allowed = {
        'SessionDataCleaner':
            'an app-lifetime listener that nothing depends on: there is no '
            'interface to depend on',
        'UpgraderUpdateChecker':
            'AppUpdateGate needs the concrete `upgrader`; the module also '
            'exposes it as `UpdateChecker`, which is what everything else '
            'depends on',
      };
      final offenders = <String>[];
      for (final s in lib) {
        for (final m in bare.allMatches(s.code)) {
          if (allowed.containsKey(m[1])) continue;
          final header = m[2]!;
          final ok =
              header.contains('extends Bloc<') ||
              header.contains('extends Cubit<') ||
              header.contains(RegExp(r'implements\s+UseCase<'));
          if (!ok) offenders.add('${s.path}: ${m[1]}');
        }
      }
      _expectNone(
        offenders,
        'Register `@LazySingleton(as: Interface)`: consumers depend on the '
        'interface, never the implementation.',
      );
    });
  });

  group('presentation', () {
    final ui = lib
        .where(
          (s) =>
              s.inDir('presentation') ||
              s.inDir('design_system') ||
              s.inDir('app') ||
              s.path.contains('/packages/') ||
              s.path.startsWith('packages/'),
        )
        .toList();

    test('no hard-coded colours', () {
      _expectNone(
        _offenders(
          ui,
          RegExp(r'\bColors\.\w+|\bColor\(\s*0x|\bColor\.from'),
          allowed: const {
            'error_screen.dart':
                'built where no Theme exists (the failure may be in the '
                'theme itself), so it must not depend on one',
          },
        ),
        'Use context.colorScheme.* so light, dark and high-contrast themes '
        'work.',
      );
    });

    test('MediaQuery is read through its aspect', () {
      _expectNone(
        _offenders(ui, RegExp(r'MediaQuery\.of\(')),
        'Use MediaQuery.sizeOf / textScalerOf / ...: `of` rebuilds on every '
        'change of any property.',
      );
    });

    test('navigation is typed, never a string path', () {
      _expectNone(
        _offenders(
          lib,
          RegExp(
            r'''\.(go|push|replace)\(\s*['"]|Navigator\.of\([^)]*\)\.push''',
          ),
          allowed: const {
            'sheet_route.dart':
                'showSheet asks a question, like showDialog: it has no address',
          },
        ),
        'Use the typed route: `const XRoute().go(context)`.',
      );
    });

    test('no literal text in widgets', () {
      _expectNone(
        _offenders(
          ui,
          RegExp(r'''\bText\(\s*['"]|\bSemantics\([^)]*label:\s*['"]'''),
        ),
        'Every visible or spoken string is an ARB key: `context.l10n.key`.',
      );
    });
  });

  group('repository hygiene', () {
    test('every ignore is justified', () {
      final unjustified = <String>[];
      for (final s in [...lib, ..._sources(tests: true)]) {
        final lines = s.text.split('\n');
        for (var i = 0; i < lines.length; i++) {
          final line = lines[i];
          final m = RegExp(r'//\s*ignore(_for_file)?:\s*(.*)$')
              .firstMatch(line);
          if (m == null) continue;
          final sameLine =
              RegExp(r'[(,]\s*\S').hasMatch(m[2]!) ||
              m[2]!.contains(' ') &&
                  m[2]!.trim().split(RegExp(r'[,\s]+')).length > 1 &&
                  m[2]!.contains(RegExp(r'[a-z]{4,}\s+[a-z]{3,}'));
          final above = i > 0 && lines[i - 1].trimLeft().startsWith('//');
          if (!sameLine && !above) unjustified.add('${s.path}:${i + 1}');
        }
      }
      _expectNone(unjustified, 'Say why the ignore is safe, in a comment.');
    });

    test('the pre-commit hook and Dependabot configuration are present', () {
      final hook = File('.githooks/pre-commit');
      expect(hook.existsSync(), isTrue);
      expect(
        hook.statSync().mode & 0x49,
        isNot(0),
        reason: '.githooks/pre-commit must be executable (chmod +x)',
      );
      expect(hook.readAsStringSync(), contains('analyze --fatal-infos'));
      final dependabot = File('.github/dependabot.yml').readAsStringSync();
      for (final ecosystem in ['pub', 'github-actions']) {
        expect(dependabot, contains('package-ecosystem: $ecosystem'));
      }
    });

    test('git does not ignore source files', () {
      // An ignore rule that is too wide goes unnoticed where the files were
      // written: they are still on disk, and only a fresh clone breaks.
      final hidden = Process.runSync('git', [
        'ls-files',
        '--others',
        '--ignored',
        '--exclude-standard',
        '--',
        ...['lib', 'test', 'integration_test', 'packages', 'bricks', 'tool'],
      ]);
      // A copy without git history has nothing to check.
      if (hidden.exitCode != 0) return;
      _expectNone([
        for (final path in '${hidden.stdout}'.split('\n'))
          if (path.contains('.dart') &&
              !path.contains(RegExp('(^|/)(build|[.]dart_tool|coverage)/')))
            path,
      ], 'Narrow the rule in .gitignore, and commit the files.');
    });

    test('every coverage ignore is justified', () {
      final unjustified = <String>[];
      for (final s in lib) {
        final lines = s.text.split('\n');
        for (var i = 0; i < lines.length; i++) {
          if (!lines[i].contains('coverage:ignore-start') &&
              !lines[i].contains('coverage:ignore-line')) {
            continue;
          }
          final sameLine = RegExp(r'coverage:ignore-\w+\s*\S')
              .hasMatch(lines[i]);
          final below =
              i + 1 < lines.length && lines[i + 1].trimLeft().startsWith('//');
          if (!sameLine && !below) unjustified.add('${s.path}:${i + 1}');
        }
      }
      _expectNone(unjustified, 'Say why the code cannot run in a test VM.');
    });

    test(
      'dependencies are constrained, and every package is in the workspace',
      () {
        final loose = <String>[];
        final pubspecs = [
          File('pubspec.yaml'),
          ...Directory('packages')
              .listSync()
              .map((d) => File('${d.path}/pubspec.yaml'))
              .where((f) => f.existsSync()),
        ];
        for (final f in pubspecs) {
          for (final line in f.readAsLinesSync()) {
            if (RegExp(r'^\s{2}[\w_]+:\s*any\s*$').hasMatch(line)) {
              loose.add('${f.path}: ${line.trim()}');
            }
          }
        }
        _expectNone(
          loose,
          'Pin a version range: `any` lets a major upgrade in.',
        );

        final root = File('pubspec.yaml').readAsStringSync();
        for (final d in Directory(
          'packages',
        ).listSync().whereType<Directory>()) {
          final name = d.path.split('/').last;
          expect(
            root.contains('- packages/$name'),
            isTrue,
            reason: '$name is missing from the workspace list in pubspec.yaml',
          );
          expect(
            File('${d.path}/analysis_options.yaml').readAsStringSync(),
            contains('analysis/strict.yaml'),
            reason: '$name must use the shared strict analysis options',
          );
        }
      },
    );
  });
}
