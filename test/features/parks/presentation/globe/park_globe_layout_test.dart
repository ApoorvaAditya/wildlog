import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/globe/park_globe_layout.dart';
import 'package:wildlog/features/parks/presentation/globe/park_globe_look.dart';
import 'package:wildlog/theme/app_theme.dart';
import 'package:wildlog/theme/field_colors.dart';

import '../../helpers.dart';

void main() {
  test('lists every park, territories included, with its status', () {
    final layout = ParkGlobeLayout.of(
      overviewOf({'zion': ParkStatus.completed}),
    );
    expect(layout.parks.map((p) => (p.park.id.value, p.status)), [
      ('american-samoa', ParkStatus.notVisited),
      ('yosemite', ParkStatus.notVisited),
      ('zion', ParkStatus.completed),
    ]);
  });

  test('looks first at the middle of most parks', () {
    final layout = ParkGlobeLayout.of(overviewOf());
    expect(layout.center.lat, closeTo(37.3, 0.01));
    expect(layout.center.lng, closeTo(-119.5, 0.01));
    expect(layout.span, inInclusiveRange(8, 120));

    final one = ParkGlobeLayout.of(
      overviewOf().copyWith(catalog: catalogOf([parkOf()])),
    );
    expect(one.span, 8);
    final polar = ParkGlobeLayout.of(
      overviewOf().copyWith(
        catalog: catalogOf([parkOf(latitude: 80, longitude: 10)]),
      ),
    );
    expect(polar.center.lat, 60);
  });

  test('parkAt finds the nearest park within reach', () {
    final layout = ParkGlobeLayout.of(overviewOf());
    expect(
      layout.parkAt(37.4, -113, reach: 1).map((p) => p.id.value),
      const Some('zion'),
    );
    expect(layout.parkAt(37.4, -116, reach: 1), const None());
    // Across the antimeridian, American Samoa is still near.
    expect(
      layout.parkAt(-14.25, 189.4, reach: 1).map((p) => p.id.value),
      const Some('american-samoa'),
    );
  });

  test('each status has its own dot, visited ones on top', () {
    final night = AppTheme.dark().colorScheme;
    final looks = {
      for (final status in ParkStatus.values)
        status: parkDotLook(status, night),
    };
    expect(looks.values.map((l) => l.order).toSet(), hasLength(4));
    expect(looks[ParkStatus.completed]?.order, 3);
    expect(looks[ParkStatus.needToGoBack]?.fill, FieldColors.clear);
    expect(
      looks[ParkStatus.notVisited]?.radius,
      lessThan(looks[ParkStatus.completed]?.radius ?? 0),
    );
  });
}
