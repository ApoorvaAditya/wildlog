// Wires the generated feature into the app so it compiles and runs:
//
// 1. lib/infrastructure/storage/app_storage_namespace.dart: a new namespace
//    value, its store name and its (empty) migrations.
// 2. lib/l10n/arb/app_*.arb: the feature's strings (English text in every
//    language: translate the non-English files).
// 3. lib/app/app_router.dart: the feature's typed route.
//
// Every step is idempotent and fails loudly if its anchor is missing (the
// project drifted from the template) rather than half-wiring. Mason runs the
// hook in the directory `mason make` was called from: the repository root.
import 'dart:convert';
import 'dart:io';

import 'package:mason/mason.dart';

void run(HookContext context) {
  final raw = (context.vars['name'] as String).trim();
  final package = context.vars['package'] as String;
  final words = _words(raw);
  if (words.isEmpty) {
    throw const FormatException('The feature name has no letters or digits.');
  }
  final lower = words.map((w) => w.toLowerCase()).toList();
  final snake = lower.join('_');
  final camel = lower.first +
      lower.skip(1).map((w) => w[0].toUpperCase() + w.substring(1)).join();
  final sentence = lower.join(' ');
  final sentenceCase = sentence[0].toUpperCase() + sentence.substring(1);

  final edited = <String>[
    _wireNamespace(camel, snake, sentenceCase),
    ..._wireStrings(camel, sentenceCase),
    _wireRoute(package, camel, snake),
  ];
  Process.runSync(Platform.resolvedExecutable, [
    'format',
    ...edited.where((f) => f.endsWith('.dart')),
    'lib/features/$snake',
    'test/features/$snake',
  ]);

  context.logger
    ..info('')
    ..success('Wired "$raw" into the app:')
    ..info('  storage namespace (scope + migrations), ARB keys, router')
    ..info('Next:')
    ..info(
      '  1. Translate the new keys in the non-English lib/l10n/arb/app_*.arb '
      'files (they contain English text).',
    )
    ..info('  2. fvm dart run build_runner build --workspace')
    ..info('     (stop a running watcher first)')
    ..info('  3. fvm dart run tool/pseudo_localizations.dart')
    ..info(
        '     (refreshes the pseudo-localized test strings for the new keys)')
    ..info('  4. fvm dart fix --apply && fvm dart analyze --fatal-infos')
    ..info(
      '  5. Add the new store name and scope to '
      'test/infrastructure/storage/app_storage_namespace_test.dart',
    )
    ..info('  6. fvm flutter test');
}

List<String> _words(String input) => RegExp(
      r'[A-Z]+(?![a-z])|[A-Z]?[a-z]+|[0-9]+',
    ).allMatches(input).map((m) => m[0]!).toList();

String _read(String path) {
  final file = File(path);
  if (!file.existsSync()) {
    throw FileSystemException(
      'Expected file not found (run mason from the repository root)',
      path,
    );
  }
  return file.readAsStringSync();
}

String _wireNamespace(String camel, String snake, String sentenceCase) {
  const path = 'lib/infrastructure/storage/app_storage_namespace.dart';
  var source = _read(path);
  if (RegExp('^  $camel[,;]\$', multiLine: true).hasMatch(source)) {
    return path; // already wired
  }

  final enumStart = source.indexOf('enum AppStorageNamespace');
  final listEnd = enumStart < 0 ? -1 : source.indexOf(';', enumStart);
  if (listEnd < 0)
    throw StateError('$path: enum AppStorageNamespace not found');
  source = '${source.substring(0, listEnd)},\n\n  /// $sentenceCase.\n  $camel;'
      '${source.substring(listEnd + 1)}';

  source = _addSwitchArm(
    source,
    'String get storageName => switch (this) {',
    "$camel => '$snake',",
    path,
  );
  // A new feature's data is the signed-in user's by default (erased on
  // sign-out); change it to `StorageScope.device` for app-wide preferences.
  source = _addSwitchArm(
    source,
    'StorageScope get scope => switch (this) {',
    '$camel => StorageScope.user,',
    path,
  );
  source = _addSwitchArm(
    source,
    'List<StorageMigration> get migrations => switch (this) {',
    '$camel => const [],',
    path,
  );
  File(path).writeAsStringSync(source);
  return path;
}

String _addSwitchArm(String source, String anchor, String arm, String path) {
  final start = source.indexOf(anchor);
  if (start < 0) throw StateError('$path: "$anchor" not found');
  final end = source.indexOf('\n  };', start);
  if (end < 0) throw StateError('$path: end of "$anchor" not found');
  return '${source.substring(0, end)}\n    $arm${source.substring(end)}';
}

List<String> _wireStrings(String camel, String sentenceCase) {
  final strings = <String, String>{
    '${camel}Title': sentenceCase,
    '${camel}Empty': 'Nothing saved yet.',
    '${camel}InputLabel': 'Title',
    '${camel}SaveButton': 'Save',
    '${camel}ErrorStorage': "Couldn't access saved data.",
    '${camel}ErrorCorruptedData': "Saved data couldn't be read.",
  };
  const template = 'lib/l10n/arb/app_en.arb';
  _read(template); // fail loudly if the project has no ARB files
  final edited = <String>[];
  final files = Directory('lib/l10n/arb')
      .listSync()
      .whereType<File>()
      .where((f) => RegExp(r'app_[A-Za-z_]+\.arb$').hasMatch(f.path))
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));
  for (final file in files) {
    final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    if (json.containsKey('${camel}Title')) continue; // already wired
    final isTemplate = file.path.endsWith('app_en.arb');
    strings.forEach((key, value) {
      json[key] = value;
      if (isTemplate) json['@$key'] = {'description': '$sentenceCase: $key.'};
    });
    file.writeAsStringSync(
      '${const JsonEncoder.withIndent('  ').convert(json)}\n',
    );
    edited.add(file.path);
  }
  return edited;
}

String _wireRoute(String package, String camel, String snake) {
  const path = 'lib/app/app_router.dart';
  var source = _read(path);
  if (source.contains('\$${camel}Route')) return path; // already wired

  final routes = RegExp(r'routes:\s*\[([^\]]*)\]').firstMatch(source);
  if (routes == null) throw StateError('$path: routes list not found');
  final items = routes[1]!.trim().replaceAll(RegExp(r',\s*$'), '');
  source = source.replaceRange(
    routes.start,
    routes.end,
    'routes: [$items, \$${camel}Route]',
  );

  // Insert the import in sorted position among the package imports.
  final import = "import 'package:$package/features/$snake/presentation/routes/"
      "${snake}_route.dart';";
  final lines = source.split('\n');
  final imports = [
    for (var i = 0; i < lines.length; i++)
      if (lines[i].startsWith("import 'package:")) i,
  ];
  if (imports.isEmpty) throw StateError('$path: no package imports found');
  final after = imports.lastWhere(
    (i) => lines[i].compareTo(import) < 0,
    orElse: () => -1,
  );
  var at = after < 0 ? imports.first : after + 1;
  // Never split a multi-line import (`import '...'\n    show X;`).
  while (after >= 0 && at < lines.length && lines[at].startsWith(' ')) {
    at++;
  }
  lines.insert(at, import);
  File(path).writeAsStringSync(lines.join('\n'));
  return path;
}
