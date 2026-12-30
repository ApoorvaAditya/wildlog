import 'package:flutter_test/flutter_test.dart';
import 'package:world_globe/world_globe.dart';

void main() {
  const border = [
    (lat: 0.0, lng: 0.0),
    (lat: 0.0, lng: 9.0),
    (lat: 9.0, lng: 0.0),
  ];
  const hole = [
    (lat: 1.0, lng: 1.0),
    (lat: 1.0, lng: 2.0),
    (lat: 2.0, lng: 1.0),
  ];
  const island = [
    (lat: -5.0, lng: 20.0),
    (lat: -5.0, lng: 21.0),
    (lat: -6.0, lng: 20.0),
    (lat: -6.0, lng: 21.0),
  ];

  test('packs shapes with holes, and dots', () {
    final land = GlobeLand(
      shapes: const [
        [
          [border, hole],
          [island],
        ],
        [
          [border],
        ],
      ],
      dots: const [(lat: 3, lng: 73), (lat: 43, lng: 12)],
      dotRadius: 24000,
    );

    expect(land.length, 4);
    expect(land.message['shapes'], [2, 1]);
    expect(land.message['polygons'], [2, 1, 1]);
    expect(land.message['rings'], [3, 3, 4, 3]);
    expect(land.message['points'], [
      for (final ring in [border, hole, island, border])
        for (final point in ring) ...[point.lat, point.lng],
    ]);
    expect(land.message['dots'], [3, 73, 43, 12]);
    expect(land.message['dotRadius'], 24000);
  });
}
