import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template/l10n/l10n.dart';
import 'package:template/l10n/network_failure_message.dart';

ClientErrorStatus _client(int code) =>
    ClientErrorStatus.fromCode(code).getOrElse(() => fail('not 4xx: $code'));

ServerErrorStatus _server(int code) =>
    ServerErrorStatus.fromCode(code).getOrElse(() => fail('not 5xx: $code'));

void main() {
  final failures = <NetworkFailure>[
    const NetworkFailure.noConnection(),
    const NetworkFailure.timeout(),
    const NetworkFailure.unauthorized(),
    const NetworkFailure.forbidden(),
    const NetworkFailure.notFound(),
    NetworkFailure.clientError(_client(422)),
    NetworkFailure.serverError(_server(500)),
    const NetworkFailure.badResponse(),
    const NetworkFailure.cancelled(),
    const NetworkFailure.badCertificate(),
    const NetworkFailure.unexpected(),
  ];

  for (final locale in AppLocalizations.supportedLocales) {
    test('every failure has a distinct message in $locale', () async {
      final l10n = await AppLocalizations.delegate.load(locale);
      final messages = failures.map((f) => f.message(l10n)).toList();
      expect(messages, everyElement(isNotEmpty));
      expect(messages.toSet(), hasLength(failures.length));
    });
  }

  test('supportedLocales is not empty', () {
    expect(AppLocalizations.supportedLocales, isNot(isEmpty));
    expect(AppLocalizations.supportedLocales, contains(const Locale('en')));
  });
}
