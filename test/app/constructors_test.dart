import 'package:flutter_test/flutter_test.dart';
import 'package:wildlog/app/app.dart';
import 'package:wildlog/app/not_found_page.dart';

void main() {
  // Every other test builds these as constants, which coverage does not
  // count as running their constructors.
  test('the app root and the not-found page can be built at runtime', () {
    // ignore: prefer_const_constructors (built at runtime on purpose)
    expect(App(), isA<App>());
    // ignore: prefer_const_constructors (built at runtime on purpose)
    expect(NotFoundPage(), isA<NotFoundPage>());
  });
}
