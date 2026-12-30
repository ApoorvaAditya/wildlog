import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/globe/park_globe.dart';

import '../../../../helpers/fake_globe.dart';
import '../../../../helpers/pump_app.dart';
import '../../helpers.dart';

void main() {
  late List<String> opened;

  Future<void> pump(
    WidgetTester tester, {
    Map<String, ParkStatus> statuses = const {},
  }) => tester.pumpApp(
    Scaffold(
      body: ParkGlobe(
        overview: overviewOf(statuses),
        onParkSelected: (park) => opened.add(park.id.value),
      ),
    ),
  );

  setUp(() => opened = []);

  testWidgets('sends the parks with their looks and where to look', (
    tester,
  ) async {
    await pump(tester, statuses: {'zion': ParkStatus.completed});
    await tester.pump();
    final features = switch (FakeGlobe.current.last('parks')) {
      {'parks': {'features': final List<dynamic> features}} => features,
      _ => fail('no parks'),
    };
    expect(features, hasLength(3));
    final zion = features.firstWhere(
      (f) => switch (f) {
        {'properties': {'id': 'zion'}} => true,
        _ => false,
      },
    );
    expect(zion, {
      'type': 'Feature',
      'properties': containsPair('order', 3),
      'geometry': {
        'type': 'Point',
        'coordinates': [-113.05, 37.3],
      },
    });
    expect(FakeGlobe.current.last('turn'), containsPair('animate', false));
    // Shown: the cover fades away.
    await tester.pump();
    expect(
      tester.widget<AnimatedOpacity>(find.byType(AnimatedOpacity)).opacity,
      0,
    );

    // A new status sends the parks again, and the camera stays.
    await pump(tester, statuses: {'zion': ParkStatus.needToGoBack});
    await tester.pump();
    expect(FakeGlobe.current.count('parks'), 2);
    expect(FakeGlobe.current.count('turn'), 1);
  });

  testWidgets('a tap opens the nearest park, the sea nothing', (tester) async {
    await pump(tester);
    await tester.pump();
    FakeGlobe.current
      ..tap(37.8, -119.5)
      ..tap(0, 0)
      ..say({'type': 'something else'});
    await tester.pump();
    expect(opened, ['yosemite']);
  });

  testWidgets('a page that loads again is told everything again', (
    tester,
  ) async {
    await pump(tester);
    await tester.pump();
    FakeGlobe.current.say({'type': 'ready'});
    await tester.pump();
    expect(FakeGlobe.current.count('parks'), 2);
    expect(FakeGlobe.current.count('turn'), 2);
  });

  testWidgets('says so when the device cannot draw the globe', (tester) async {
    FakeGlobe.current.canDraw = false;
    await pump(tester);
    await tester.pump();
    FakeGlobe.current.say({'type': 'failed'});
    await tester.pump();
    expect(
      find.text(
        "The globe can't be shown on this device. The map and the list still "
        'work.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('says so on a desktop with no web view', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    await pump(tester);
    expect(FakeGlobe.current.told, isEmpty);
    expect(
      find.text(
        "The globe can't be shown on this device. The map and the list still "
        'work.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('has one label for screen readers', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester);
    expect(
      find.bySemanticsLabel('Globe of parks. Use the list to open one.'),
      findsOneWidget,
    );
    semantics.dispose();
  });
}
