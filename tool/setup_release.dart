// One-time release setup helpers.
//
// Usage:
//   fvm dart run tool/setup_release.dart list
//   fvm dart run tool/setup_release.dart android-keystore [--out android]
//       [--alias upload] [--dname "CN=My App, O=My Company, C=US"]
//   fvm dart run tool/setup_release.dart secrets [--repo owner/name]
//
// `list` shows the GitHub secrets the release workflow uses and what each is
// for. `android-keystore` creates an Android upload key with `keytool`
// (random passwords, never printed, written to android/key.properties; both
// files are gitignored) and refuses to overwrite an existing key, because a
// lost upload key is painful to replace. `secrets` compares the repository's
// secrets (read-only, through the `gh` CLI) with the list.
//
// Nothing is ever uploaded for you: the commands to store the secrets are
// printed, and you run them.
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:fpdart/fpdart.dart';

/// What a secret is for, and whether a release cannot be made without it.
typedef _Secret = ({String name, String purpose, bool required});

const List<_Secret> _secrets = [
  (
    name: 'ANDROID_KEYSTORE_BASE64',
    purpose: 'Android upload keystore (base64)',
    required: true,
  ),
  (
    name: 'ANDROID_KEYSTORE_PASSWORD',
    purpose: 'Keystore and key password',
    required: true,
  ),
  (name: 'ANDROID_KEY_ALIAS', purpose: 'Key alias', required: true),
  (
    name: 'IOS_CERTIFICATE_P12_BASE64',
    purpose: 'Apple Distribution certificate, .p12 (base64)',
    required: false,
  ),
  (
    name: 'IOS_CERTIFICATE_PASSWORD',
    purpose: 'Password of the .p12',
    required: false,
  ),
  (
    name: 'IOS_PROVISIONING_PROFILE_BASE64',
    purpose: 'App Store provisioning profile (base64)',
    required: false,
  ),
  (
    name: 'APP_STORE_CONNECT_KEY_ID',
    purpose: 'App Store Connect API key id (TestFlight upload)',
    required: false,
  ),
  (
    name: 'APP_STORE_CONNECT_ISSUER_ID',
    purpose: 'App Store Connect issuer id',
    required: false,
  ),
  (
    name: 'APP_STORE_CONNECT_API_KEY_BASE64',
    purpose: 'App Store Connect API key .p8 (base64)',
    required: false,
  ),
  (
    name: 'PLAY_SERVICE_ACCOUNT_JSON',
    purpose: 'Google Play service account (Play upload)',
    required: false,
  ),
  (
    name: 'SENTRY_AUTH_TOKEN',
    purpose: 'Upload obfuscation symbols to Sentry',
    required: false,
  ),
  (name: 'SENTRY_ORG', purpose: 'Sentry organisation', required: false),
  (name: 'SENTRY_PROJECT', purpose: 'Sentry project', required: false),
];

Future<void> main(List<String> args) async {
  if (args.isEmpty) _fail('give a command');
  final rest = args.skip(1).toList();
  switch (args.first) {
    case 'list':
      _list();
    case 'android-keystore':
      await _androidKeystore(rest);
    case 'secrets':
      await _checkSecrets(rest);
    default:
      _fail('unknown command "${args.first}"');
  }
}

const String _usage = '''
Usage: fvm dart run tool/setup_release.dart <command>
  list                      the secrets the release workflow uses
  android-keystore          create an Android upload key (--out, --alias, --dname)
  secrets [--repo o/n]      compare the repository's secrets with the list''';

Never _fail(String message) {
  stderr.writeln('setup_release: $message\n\n$_usage');
  exit(64);
}

void _list() {
  for (final s in _secrets) {
    stdout.writeln(
      '${s.required ? '*' : ' '} ${s.name.padRight(36)} ${s.purpose}',
    );
  }
  stdout.writeln('\n* = needed for any Android release; the rest are optional');
}

Map<String, String> _flags(List<String> args) {
  final flags = <String, String>{};
  for (var i = 0; i < args.length; i += 2) {
    if (!args[i].startsWith('--') || i + 1 >= args.length) {
      _fail('expected "--flag value" pairs');
    }
    flags[args[i].substring(2)] = args[i + 1];
  }
  return flags;
}

/// Validates a key alias: letters, digits, `_` and `-`, 1 to 40 characters.
Either<String, String> validAlias(String alias) =>
    RegExp(r'^[A-Za-z0-9_-]{1,40}$').hasMatch(alias)
    ? right(alias)
    : left('alias must be 1-40 letters, digits, _ or -');

/// Validates a certificate subject: not blank, one line, no `"`.
Either<String, String> validDname(String dname) =>
    dname.trim().isNotEmpty && !dname.contains(RegExp('[\n\r"]'))
    ? right(dname.trim())
    : left('dname must be one non-blank line without quotes');

String _randomPassword() {
  const alphabet =
      'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  final random = Random.secure();
  return List.generate(
    32,
    (_) => alphabet[random.nextInt(alphabet.length)],
  ).join();
}

Future<void> _androidKeystore(List<String> args) async {
  final flags = _flags(args);
  final out = flags['out'] ?? 'android';
  final alias = validAlias(flags['alias'] ?? 'upload');
  final dname = validDname(
    flags['dname'] ?? 'CN=Android Upload, O=Template, C=US',
  );
  final problems = [
    ?alias.getLeft().toNullable(),
    ?dname.getLeft().toNullable(),
  ];
  if (problems.isNotEmpty) _fail(problems.join('; '));

  final keystore = File('$out/upload-keystore.jks').absolute;
  final properties = File('$out/key.properties').absolute;
  if (keystore.existsSync() || properties.existsSync()) {
    stderr.writeln(
      'setup_release: ${keystore.path} or ${properties.path} already exists.\n'
      'Not overwriting: a lost upload key is hard to replace. Move or delete '
      'them yourself if you are sure.',
    );
    exit(73);
  }
  Directory(out).createSync(recursive: true);

  final password = _randomPassword();
  final result = await Process.run(
    'keytool',
    [
      '-genkeypair',
      '-keystore', keystore.path,
      '-storetype', 'PKCS12',
      '-keyalg', 'RSA',
      '-keysize', '2048',
      '-validity', '10000',
      '-alias', alias.getOrElse((_) => 'upload'),
      '-dname', dname.getOrElse((_) => ''),
      // Passwords go through the environment, not the command line.
      '-storepass:env', 'RELEASE_KEY_PASSWORD',
      '-keypass:env', 'RELEASE_KEY_PASSWORD',
    ],
    environment: {'RELEASE_KEY_PASSWORD': password},
  );
  if (result.exitCode != 0) {
    stderr.writeln('setup_release: keytool failed:\n${result.stderr}');
    exit(result.exitCode);
  }
  properties.writeAsStringSync(
    'storeFile=${keystore.path}\n'
    'storePassword=$password\n'
    'keyAlias=${alias.getOrElse((_) => 'upload')}\n'
    'keyPassword=$password\n',
  );
  stdout
    ..writeln('Created ${keystore.path}')
    ..writeln('Wrote   ${properties.path} (passwords inside, not shown)')
    ..writeln('''

Back up both files in a password manager NOW. Then store them as GitHub
secrets (run these yourself; macOS shown, on Linux use `base64 -w0`):

  base64 -i ${keystore.path} | gh secret set ANDROID_KEYSTORE_BASE64
  grep '^storePassword=' ${properties.path} | cut -d= -f2- | gh secret set ANDROID_KEYSTORE_PASSWORD
  echo -n ${alias.getOrElse((_) => 'upload')} | gh secret set ANDROID_KEY_ALIAS

With Play App Signing (recommended) this is only the *upload* key: Google
holds the real app signing key.''');
}

Future<void> _checkSecrets(List<String> args) async {
  final flags = _flags(args);
  final result = await Process.run('gh', [
    'secret',
    'list',
    '--json',
    'name',
    if (flags['repo'] != null) ...['--repo', flags['repo']!],
  ]);
  if (result.exitCode != 0) {
    stderr.writeln(
      'setup_release: `gh secret list` failed (is gh installed and logged '
      'in, and is this a GitHub repository?):\n${result.stderr}',
    );
    exit(result.exitCode);
  }
  final present = {
    for (final item in jsonDecode(result.stdout as String) as List<dynamic>)
      (item as Map<String, dynamic>)['name'] as String,
  };
  var missingRequired = false;
  for (final s in _secrets) {
    final has = present.contains(s.name);
    if (!has && s.required) missingRequired = true;
    stdout.writeln(
      '${has
          ? 'set    '
          : s.required
          ? 'MISSING'
          : 'unset  '} '
      '${s.name.padRight(36)} ${s.purpose}',
    );
  }
  if (missingRequired) {
    stderr.writeln(
      '\nRequired secrets are missing: Android releases will fail.',
    );
    exit(1);
  }
}
