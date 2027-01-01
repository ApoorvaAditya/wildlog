import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:wildlog/features/parks/data/models/park_model.dart';

/// How light the upper edge of [image] is from [left] to [right], which are
/// shares of its width: 0 to 1, as WCAG counts it. The status bar stands on a
/// reflection of that edge.
Future<double> _light(Image image, double left, double right) async {
  const rows = 30;
  final pixels = (await image.toByteData())!.buffer.asUint8List();
  var sum = 0.0;
  var count = 0;
  for (var y = 0; y < rows; y++) {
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
  test('each picture says whether its upper edge is dark', () async {
    final json = jsonDecode(
      File('assets/parks/us.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    final parks = (json['parks'] as List<dynamic>)
        .cast<Map<String, dynamic>>()
        .map(ParkModel.fromJson);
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
      // The icons that show better where they show worst.
      final black = (math.min(time, battery) + 0.05) / 0.05;
      final white = 1.05 / (math.max(time, battery) + 0.05);
      if (park.photo?.darkTop != white > black) {
        wrong.add('${park.id}: ${white > black}');
      }
    }
    expect(wrong, isEmpty);
  });
}
