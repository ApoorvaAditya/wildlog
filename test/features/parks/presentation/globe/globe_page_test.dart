import 'package:flutter_test/flutter_test.dart';
import 'package:wildlog/features/parks/presentation/globe/globe_page.dart';

void main() {
  const loading = GlobePage.loading();
  const failed = GlobePage.failed();
  const drawn = GlobePage.running(load: 0, isShown: true);

  test('listens, then shows', () {
    expect(loading.ready(), const GlobePage.running(load: 0, isShown: false));
    expect(loading.ready().shown(), drawn);
  });

  test('a page that loads again has to be told everything again', () {
    expect(drawn.ready(), const GlobePage.running(load: 1, isShown: false));
    expect(failed.ready(), const GlobePage.running(load: 0, isShown: false));
  });

  test('only a page that listens can show something', () {
    expect(loading.shown(), loading);
    expect(failed.shown(), failed);
  });

  test('an error matters until the globe is in sight', () {
    expect(loading.failedToShow(), failed);
    expect(loading.ready().failedToShow(), failed);
    expect(drawn.failedToShow(), drawn);
  });
}
