import 'package:flutter_test/flutter_test.dart';
import 'package:template/app/startup_error_app.dart';

void main() {
  testWidgets('shows a localized, announced message', (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(const StartupErrorApp());
    await tester.pump();

    expect(
      find.text("The app couldn't start. Please close it and try again."),
      findsOneWidget,
    );
    semantics.dispose();
  });
}
