import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:template/app/error_screen.dart';

FlutterErrorDetails details() =>
    FlutterErrorDetails(exception: StateError('boom'));

Future<void> pump(WidgetTester tester, Widget child) => tester.pumpWidget(
  Directionality(textDirection: TextDirection.ltr, child: child),
);

void main() {
  testWidgets('shows the localized message and nothing technical in release', (
    tester,
  ) async {
    await pump(
      tester,
      buildErrorScreen(
        details(),
        showDetails: false,
        locale: const Locale('en'),
      ),
    );
    expect(find.textContaining('Something went wrong'), findsOneWidget);
    expect(find.textContaining('boom'), findsNothing);
  });

  testWidgets('shows the error too while developing', (tester) async {
    await pump(
      tester,
      buildErrorScreen(
        details(),
        showDetails: true,
        locale: const Locale('en'),
      ),
    );
    expect(find.textContaining('Something went wrong'), findsOneWidget);
    expect(find.textContaining('boom'), findsOneWidget);
  });

  testWidgets('uses the platform language, and English for an unknown one', (
    tester,
  ) async {
    await pump(
      tester,
      buildErrorScreen(
        details(),
        showDetails: false,
        locale: const Locale('es', 'MX'),
      ),
    );
    expect(find.textContaining('Algo salió mal'), findsOneWidget);

    await pump(
      tester,
      buildErrorScreen(
        details(),
        showDetails: false,
        locale: const Locale('xx'),
      ),
    );
    expect(find.textContaining('Something went wrong'), findsOneWidget);
  });

  testWidgets('works with no Localizations, Theme or Directionality above', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildErrorScreen(
        details(),
        showDetails: false,
        locale: const Locale('en'),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.textContaining('Something went wrong'), findsOneWidget);
  });

  testWidgets('a right-to-left language lays out right to left', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildErrorScreen(
        details(),
        showDetails: false,
        locale: const Locale('ar'),
      ),
    );
    final direction = tester.widget<Directionality>(
      find.byType(Directionality).first,
    );
    expect(direction.textDirection, TextDirection.rtl);
    // Arabic is not translated yet: the English text is shown, still safely.
    expect(find.textContaining('Something went wrong'), findsOneWidget);
  });

  test('showErrorDetails is off only in release builds', () {
    expect(showErrorDetails, !kReleaseMode);
  });

  testWidgets('installErrorScreen replaces the framework builder', (
    tester,
  ) async {
    final original = ErrorWidget.builder;
    addTearDown(() => ErrorWidget.builder = original);

    installErrorScreen(showDetails: false);
    await pump(tester, ErrorWidget.builder(details()));
    expect(find.textContaining('Something went wrong'), findsOneWidget);
  });
}
