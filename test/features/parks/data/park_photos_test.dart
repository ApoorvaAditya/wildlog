import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:wildlog/features/parks/data/models/park_model.dart';

/// How light the upper part of [image] is from [left] to [right], which are
/// shares of its width: 0 to 1, as WCAG counts it. The time and the battery
/// stand on that part (see `ParkPhotoHeader`).
Future<double> _light(Image image, double left, double right) async {
  const first = 25;
  const last = 90;
  final pixels = (await image.toByteData())!.buffer.asUint8List();
  var sum = 0.0;
  var count = 0;
  for (var y = first; y < last; y++) {
    for (
      var x = (left * image.width).round();
      x < (right * image.width).round();
      x++
    ) {
      final at = (y * image.width + x) * 4;
      sum += Color.fromARGB(
        255,
        pixels[at],
        pixels[at + 1],
        pixels[at + 2],
      ).computeLuminance();
      count++;
    }
  }
  return sum / count;
}

void main() {
  for (final country in ['us', 'ca']) {
    test(
      'each picture of $country says whether its upper part is dark',
      () async {
        final json = jsonDecode(
          File('assets/parks/$country.json').readAsStringSync(),
        ) as Map<String, dynamic>;
        final parks = (json['parks'] as List<dynamic>)
            .cast<Map<String, dynamic>>()
            .map(ParkModel.fromJson)
            .where((park) => park.photo != null);
        final wrong = <String>[];
        for (final park in parks) {
          final file = File('assets/parks/photos/${park.id}.jpg');
          final codec = await instantiateImageCodec(file.readAsBytesSync());
          final image = (await codec.getNextFrame()).image;
          // The time is on the left, the battery on the right.
          final time = await _light(image, 0.1, 0.3);
          final battery = await _light(image, 0.72, 0.95);
          image.dispose();
          codec.dispose();
          // White reads better among trees and on a blue sky, so it is chosen
          // wherever it has the 3 to 1 that icons need.
          final isDark = 1.05 / (math.max(time, battery) + 0.05) >= 3;
          if (park.photo?.darkTop != isDark) wrong.add('${park.id}: $isDark');
        }
        expect(wrong, isEmpty);
      },
    );
  }
}
