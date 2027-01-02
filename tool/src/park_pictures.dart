// What the tools that fetch park pictures share: downloading one, and cutting
// it to the app's size. Needs macOS for `sips`.
import 'dart:io';

/// Where the pictures of every country go.
const String photosFolder = 'assets/parks/photos';

const String _srgb = '/System/Library/ColorSync/Profiles/sRGB Profile.icc';

const int _width = 1200;
const int _height = 800;
const int _quality = 55;
const int _maxBytes = 180 * 1000;

/// What the site answers to [url]. Waits as long as the site asks for when this
/// was too soon after the last question.
Future<HttpClientResponse> fetch(HttpClient client, Uri url) async {
  while (true) {
    final response = await (await client.getUrl(url)).close();
    if (response.statusCode == HttpStatus.ok) return response;
    final wait = response.headers.value(HttpHeaders.retryAfterHeader);
    if (response.statusCode != HttpStatus.tooManyRequests || wait == null) {
      throw HttpException('${response.statusCode}', uri: url);
    }
    await response.drain<void>();
    await Future<void>.delayed(Duration(seconds: int.parse(wait) + 1));
  }
}

/// Downloads [url] to [target].
Future<void> download(HttpClient client, String url, File target) async {
  final response = await fetch(client, Uri.parse(url));
  final part = File('${target.path}.part');
  await response.pipe(part.openWrite());
  part.renameSync(target.path);
}

/// Scales [full] to cover the frame, cuts the middle out of it and writes it to
/// [target] as a JPEG without camera metadata. Returns its size.
Future<int> cutPicture(File full, File target, Directory downloads) async {
  final (width, height) = await _size(full);
  final wide = width * _height > height * _width;
  final scaled = '${downloads.path}/scaled.tif';
  await _sips([
    ...['-s', 'format', 'tiff', '--matchTo', _srgb],
    if (wide) ...['--resampleHeight', '$_height'],
    if (!wide) ...['--resampleWidth', '$_width'],
    ...[full.path, '--out', scaled],
  ]);

  var quality = _quality;
  while (true) {
    await _sips([
      ...['-s', 'format', 'jpeg', '-s', 'formatOptions', '$quality'],
      ...['--cropToHeightWidth', '$_height', '$_width'],
      ...[scaled, '--out', target.path],
    ]);
    final bytes = _withoutMetadata(target.readAsBytesSync());
    if (bytes.length <= _maxBytes || quality <= 30) {
      target.writeAsBytesSync(bytes);
      File(scaled).deleteSync();
      return bytes.length;
    }
    quality -= 5;
  }
}

Future<(int, int)> _size(File image) async {
  final output = await _sips([
    '-g',
    'pixelWidth',
    '-g',
    'pixelHeight',
    image.path,
  ]);
  int read(String key) =>
      int.parse(RegExp('$key: (\\d+)').firstMatch(output)!.group(1)!);
  return (read('pixelWidth'), read('pixelHeight'));
}

Future<String> _sips(List<String> arguments) async {
  final result = await Process.run('sips', arguments);
  if (result.exitCode != 0) {
    throw ProcessException('sips', arguments, '${result.stderr}');
  }
  return result.stdout as String;
}

/// Drops the EXIF, XMP and Photoshop blocks and comments of a JPEG, which can
/// say where and with what a picture was taken. The colour profile stays.
List<int> _withoutMetadata(List<int> jpeg) {
  const dropped = {0xe1, 0xed, 0xfe};
  final kept = <int>[...jpeg.take(2)];
  var at = 2;
  while (at + 4 <= jpeg.length && jpeg[at] == 0xff && jpeg[at + 1] != 0xda) {
    final end = at + 2 + (jpeg[at + 2] << 8 | jpeg[at + 3]);
    if (!dropped.contains(jpeg[at + 1])) kept.addAll(jpeg.sublist(at, end));
    at = end;
  }
  return kept..addAll(jpeg.sublist(at));
}
