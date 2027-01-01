/// The lines a park's [name] takes in a bar with room for [width], measured
/// with [measure].
///
/// One line when it fits. Otherwise two, broken between words: as many words
/// as fit on the first, the rest on the second, which the bar fades out where
/// it ends. A name of one word stays on one line.
List<String> barLines(
  String name, {
  required double width,
  required double Function(String text) measure,
}) {
  final words = name.split(' ');
  if (words.length == 1 || measure(name) <= width) return [name];
  var taken = 1;
  while (taken < words.length - 1 &&
      measure(words.take(taken + 1).join(' ')) <= width) {
    taken++;
  }
  return [words.take(taken).join(' '), words.skip(taken).join(' ')];
}
