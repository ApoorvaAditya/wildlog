// Fetches the picture and description of every US park: writes
// `assets/parks/photos/<id>.jpg` and the `description` and `photo` of each park
// in `assets/parks/us.json`.
//
// The source is the National Park Service API's answer for all its units:
//   curl "https://developer.nps.gov/api/v1/parks?limit=500&api_key=$NPS_KEY" \
//     -o /tmp/nps/parks.json
//   fvm dart run tool/fetch_park_photos.dart /tmp/nps/parks.json /tmp/nps/full
//
// The second argument is where the full-size pictures are downloaded to (about
// 300 MB); ones already there are not fetched again. Needs macOS: the pictures
// are cut to size with `sips`. See docs/park-data.md for how they were chosen.
import 'dart:convert';
import 'dart:io';

const String _catalog = 'assets/parks/us.json';
const String _photos = 'assets/parks/photos';
const String _srgb = '/System/Library/ColorSync/Profiles/sRGB Profile.icc';

const int _width = 1200;
const int _height = 800;
const int _quality = 55;
const int _maxBytes = 180 * 1000;

/// A chosen picture.
class _Picture {
  /// One of the pictures the API lists for the park itself, which also gives
  /// its credit and alternative text. [alt] replaces a text that says too
  /// little.
  const new(this.url, {this.alt}) : credit = null;

  /// A picture from one of the Park Service's photo galleries, which the parks
  /// answer does not list: credit and alternative text are copied from there.
  const new gallery(this.url, {required this.credit, required this.alt});

  final String url;
  final String? credit;
  final String? alt;
}

/// Descriptions the API leaves empty, in the Park Service's own words from the
/// park's page on nps.gov.
const Map<String, String> _descriptions = {
  'yellowstone':
      'On March 1, 1872, Yellowstone became the first national park for all '
      'to enjoy the unique hydrothermal wonders. Today, millions of people '
      'come here each year to camp, hike, and enjoy the majesty of the park.',
};

const Map<String, _Picture> _pictures = {
  'acadia': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/5AAEED3A-FE4F-72BF-4C2F4D667A520762.jpg',
  ),
  'american-samoa': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C84F8DB-1DD8-B71B-0BD434E17818331B.jpg',
    alt:
        'White sand beach and turquoise water on Ofu Island, with green '
        'peaks beyond.',
  ),
  'arches': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C7A0B2B-1DD8-B71B-0BE0E26B0740AA6B.jpg',
  ),
  'badlands': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C82EE63-1DD8-B71B-0BD6EE0FDCB5D402.jpg',
  ),
  'big-bend': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/8AEFBCCC-0C9E-92DD-5E2B311EC6DA0339.jpg',
  ),
  'biscayne': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C870533-1DD8-B71B-0B70CFF5EF6538F1.jpg',
    alt: 'Boca Chita Key and its lighthouse, with downtown Miami beyond.',
  ),
  'black-canyon-of-the-gunnison': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C8166E8-1DD8-B71B-0BDEB9A4EEEED807.jpg',
  ),
  'bryce-canyon': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/61F08520-E14F-18F2-BF5F3D89482631BD.jpg',
  ),
  'canyonlands': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C7A525D-1DD8-B71B-0B8E59D2EB39F6D0.jpg',
  ),
  'capitol-reef': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C82E601-1DD8-B71B-0BCB6A40DE28B1CB.jpg',
  ),
  'carlsbad-caverns': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/29C3C977-AAE6-B7FD-3C107828D704A5CB.jpg',
  ),
  'channel-islands': _Picture.gallery(
    'https://www.nps.gov/npgallery/GetAsset/EF269C25-155D-4519-3EA5-CD8BB029721A',
    credit: 'NPS',
    alt: 'Aerial view of Anacapa Island surrounded by ocean.',
  ),
  'chiricahua': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3AA42DAB-A4B2-BF29-C512A967630CAFDD.jpg',
  ),
  'congaree': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/1E4A1941-EF4F-C617-E6E802845527D9B9.jpg',
  ),
  'crater-lake': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C7B227E-1DD8-B71B-0BEECDD24771C381.jpg',
  ),
  'cuyahoga-valley': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/F82FA0CD-D84B-D131-1A778346760D24FB.jpg',
  ),
  'death-valley': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C7EC929-1DD8-B71B-0B6F8851F7D62846.jpg',
  ),
  'denali': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C83C9C7-1DD8-B71B-0B9B669ED961F97E.jpg',
  ),
  'dry-tortugas': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/118820B9-C5E9-8F61-A13518524D564AE8.jpg',
  ),
  'everglades': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/9129B4B4-EA59-9DB9-4A5FCCA936E31FC8.jpg',
  ),
  'gates-of-the-arctic': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C7A8B6B-1DD8-B71B-0B8B89FE0C6B6F4F.jpg',
  ),
  'gateway-arch': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/6DCA23DD-D16D-8AD7-18C71B3C9A500F87.jpg',
  ),
  'glacier': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/1F147B77-D1E9-3D10-61ABDA0E4A8D803D.jpg',
  ),
  'glacier-bay': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C79135D-1DD8-B71B-0BDF788A6D50B7A9.jpg',
  ),
  'grand-canyon': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/6DB76AE7-D151-6009-38541DF5F185BA0F.jpg',
    alt:
        'Winter clouds and fog around a snow-covered promontory in the canyon.',
  ),
  'grand-teton': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/769E01AF-98C8-ECA3-7799030A09A7F685.jpg',
  ),
  'great-basin': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/FD29737E-9549-8EF4-90C1076486DE559A.jpeg',
  ),
  'great-sand-dunes': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/B841835F-9E6C-AB24-2A2DCCD0200F302B.jpg',
  ),
  'great-smoky-mountains': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C80F1CC-1DD8-B71B-0B784AC1BCA74166.jpg',
  ),
  'guadalupe-mountains': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C825533-1DD8-B71B-0B6FDF436F604A3C.jpg',
  ),
  'haleakala': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3D05E583-1DD8-B71B-0BBFF82F7F78AF6A.jpg',
  ),
  'hawaii-volcanoes': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/DB1AA9A9-DDAE-CF83-7EDB42B91684D801.jpg',
  ),
  'hot-springs': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/2417D601-FF9E-BFD8-5C6BD4375064FAD1.jpg',
    alt: 'Stone entrance pillars in front of a row of four bathhouses.',
  ),
  'indiana-dunes': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/9253EDFB-AAFD-E111-B985CD2747F5C48F.jpg',
  ),
  'isle-royale': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C7AC355-1DD8-B71B-0B9C2F07853F39F1.jpg',
  ),
  'joshua-tree': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/94563175-E49B-7FC9-C054DDB9EB3B4217.jpg',
  ),
  'katmai': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C7A35BF-1DD8-B71B-0BB1644AA6CF4C8B.jpg',
  ),
  'kenai-fjords': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/BCC539E0-C12C-F7DF-5A919EE253882B5A.jpg',
  ),
  'kings-canyon': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C7A250B-1DD8-B71B-0BCF61A89A8B2970.jpg',
  ),
  'kobuk-valley': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C7A1214-1DD8-B71B-0B00D823BD9BF4CF.jpg',
  ),
  'lake-clark': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C7AA70A-1DD8-B71B-0BCA87C6E2CA136E.jpg',
  ),
  'lassen-volcanic': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C873811-1DD8-B71B-0B9C62ED8E12E7B5.jpg',
  ),
  'mammoth-cave': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/0DB94E27-0FF0-E98D-2F0AA9F8B4800869.jpg',
  ),
  'mesa-verde': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C7C0089-1DD8-B71B-0BC397BA671C0616.jpg',
  ),
  'mount-rainier': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/1FD67031-C1A8-4462-6B815FF24500A576.jpeg',
  ),
  'new-river-gorge': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C7E8F1F-1DD8-B71B-0B03B737CD7AE489.jpg',
    alt: 'The New River curving around a forested mountain, seen from above.',
  ),
  'north-cascades': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C7A5CC2-1DD8-B71B-0BC0F615561921EE.jpg',
  ),
  'ocmulgee-mounds': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C797774-1DD8-B71B-0B2DA9E973C5AD89.jpg',
    alt: 'Grass-covered earthen mounds under a cloudy sky.',
  ),
  'olympic': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C7B1C43-1DD8-B71B-0B40240896925A49.jpg',
  ),
  'petrified-forest': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C85C078-1DD8-B71B-0BD76F126AAEA9B3.jpg',
  ),
  'pinnacles': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/9CCA8ED3-ABB9-CB69-EF4B32F2ADACEC47.jpeg',
  ),
  'redwood': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/98E40FEC-B73D-6A30-593481BBD8E895D3.jpg',
    alt: 'A trail through ferns among tall redwood trunks.',
  ),
  'rocky-mountain': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/085DF23D-B12F-CD2D-A986EAE0DCC8B633.jpg',
  ),
  'saguaro': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C858903-1DD8-B71B-0BE2312B40DB3D26.jpg',
    alt: 'Saguaro cacti and desert hills dusted with snow.',
  ),
  'sequoia': _Picture.gallery(
    'https://www.nps.gov/npgallery/GetAsset/FDB61F37-F973-4EFE-B2BA-18AA9957DBA8',
    credit: 'NPS',
    alt:
        'Five large sequoias lined up horizontally in the forest with slightly '
        'burned bases.',
  ),
  'shenandoah': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/F70EB558-FEEB-0922-298AAABDAD9987CD.jpg',
  ),
  'theodore-roosevelt': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C793AD5-1DD8-B71B-0B4A3C1BFA5B4C83.jpg',
  ),
  'virgin-islands': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/1F0534AF-91EB-443B-41760F790BE42778.jpg',
  ),
  'voyageurs': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/326AE66F-9AD6-4E13-B9F5362F632938E3.jpg',
  ),
  'white-sands': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/7CA16410-A412-1F05-2D92EB04EEB27980.jpg',
  ),
  'wind-cave': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/7947CCD9-AC9E-CF65-A4B587F2C8185044.jpg',
  ),
  'wrangell-st-elias': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C7AAD63-1DD8-B71B-0BCE10FFD741A687.jpg',
  ),
  'yellowstone': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C7D5920-1DD8-B71B-0B83F012ED802CEA.jpg',
  ),
  'yosemite': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/3C84CAEC-1DD8-B71B-0BA0EEA50BB40F8B.jpg',
  ),
  'zion': _Picture(
    'https://www.nps.gov/common/uploads/structured_data/68BFC1AC-BF96-629F-89D261D78F181C64.jpg',
  ),
};

Future<void> main(List<String> arguments) async {
  if (arguments.length != 2) {
    stderr.writeln('Usage: fetch_park_photos.dart <parks.json> <downloads>');
    exitCode = 64;
    return;
  }
  final units = _units(File(arguments[0]).readAsStringSync());
  final downloads = Directory(arguments[1])..createSync(recursive: true);
  Directory(_photos).createSync(recursive: true);

  final file = File(_catalog);
  final catalog = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  final client = HttpClient();
  var total = 0;
  for (final park in (catalog['parks'] as List).cast<Map<String, dynamic>>()) {
    final id = park['id'] as String;
    final code = (park['sources'] as Map<String, dynamic>)['nps'];
    final unit = units[code];
    final picture = _pictures[id];
    if (unit == null || picture == null) {
      throw StateError('No Park Service data or picture for $id');
    }
    // Named by the picture, so a changed choice is fetched anew.
    final name = Uri.parse(picture.url).pathSegments.last;
    final full = File('${downloads.path}/$name');
    if (!full.existsSync()) await _download(client, picture.url, full);
    total += await _cut(full, File('$_photos/$id.jpg'), downloads);

    final listed = (unit['images'] as List)
        .cast<Map<String, dynamic>>()
        .where((image) => image['url'] == picture.url)
        .firstOrNull;
    final credit = picture.credit ?? listed?['credit'] as String?;
    final alt = picture.alt ?? listed?['altText'] as String?;
    if (credit == null || alt == null) {
      throw StateError('The picture of $id is no longer listed');
    }
    park['description'] =
        _descriptions[id] ?? _clean(unit['description'] as String);
    // Measured by test/features/parks/data/park_photos_test.dart, which says
    // so when a new picture needs another.
    final isDark = (park['photo'] as Map<String, dynamic>?)?['darkTop'] == true;
    park['photo'] = {
      'credit': credit,
      'alt': _sentence(alt),
      if (isDark) 'darkTop': true,
    };
    stdout.writeln(id);
  }
  client.close();
  file.writeAsStringSync(
    '${const JsonEncoder.withIndent('  ').convert(catalog)}\n',
  );
  stdout.writeln('${total ~/ 1000} KB of pictures');
}

Map<Object?, Map<String, dynamic>> _units(String answer) {
  final json = jsonDecode(answer) as Map<String, dynamic>;
  return {
    for (final unit in (json['data'] as List).cast<Map<String, dynamic>>())
      unit['parkCode']: unit,
  };
}

String _clean(String text) => text.trim().replaceAll(RegExp(r'\s+'), ' ');

String _sentence(String text) {
  final clean = _clean(text);
  final first = clean.indexOf(RegExp('[A-Za-z]'));
  final capital = clean.replaceRange(
    first,
    first + 1,
    clean[first].toUpperCase(),
  );
  return capital.endsWith('.') ? capital : '$capital.';
}

Future<void> _download(HttpClient client, String url, File target) async {
  final response = await (await client.getUrl(Uri.parse(url))).close();
  if (response.statusCode != HttpStatus.ok) {
    throw HttpException('${response.statusCode}', uri: Uri.parse(url));
  }
  final part = File('${target.path}.part');
  await response.pipe(part.openWrite());
  part.renameSync(target.path);
}

/// Scales [full] to cover the frame, cuts the middle out of it and writes it to
/// [target] as a JPEG without camera metadata. Returns its size.
Future<int> _cut(File full, File target, Directory downloads) async {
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
