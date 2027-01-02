// Fetches the picture of every Canadian park from Wikimedia Commons: writes
// `assets/parks/photos/<id>.jpg` and the `photo` of each park in
// `assets/parks/ca.json`.
//
//   fvm dart run tool/fetch_ca_park_photos.dart /tmp/commons
//
// The argument is where the full-size pictures are downloaded to (about
// 300 MB). Ones already there are not fetched again, so the tool can
// be stopped and run again. Needs macOS: the pictures are cut to size with
// `sips`. See docs/park-data.md for how they were chosen.
import 'dart:convert';
import 'dart:io';

import 'src/park_pictures.dart';

const String _catalog = 'assets/parks/ca.json';

const Duration _pause = Duration(seconds: 15);

/// The licences the app can use. Each asks for the author's name at most, or
/// for the cut picture to stay under the same licence.
final RegExp _free = RegExp(
  r'^(Public domain|CC0( 1\.0)?|CC BY(-SA)? \d\.\d( [a-z]{2})?)$',
);

/// A chosen picture.
class _Picture {
  const new(this.page, {required this.alt, this.author});

  /// Its page on Commons.
  final String page;

  /// What it shows.
  final String alt;

  /// Who made it, where Commons does not say just that in Latin letters.
  final String? author;
}

const Map<String, _Picture> _pictures = {
  'ca-akami-uapishku-kakkasuak-mealy-mountains': _Picture(
    'https://commons.wikimedia.org/wiki/File:Mealy_Mountains_Labrador_1.jpg',
    alt: 'A dark blue lake between bare, rocky hills in the Mealy Mountains.',
  ),
  'ca-aulavik': _Picture(
    'https://commons.wikimedia.org/wiki/File:Thomsen_River_(Banks_Island,_NWT,_Canada)_07.jpg',
    alt: 'The wide, shallow Thomsen River between low tundra hills.',
  ),
  'ca-auyuittuq': _Picture(
    'https://commons.wikimedia.org/wiki/File:Auyuittuq_NP_1_2001-07-25.jpg',
    alt: 'A glacier winding past a sheer, dark rock face.',
  ),
  'ca-banff': _Picture(
    'https://commons.wikimedia.org/wiki/File:Moraine_Lake_17092005.jpg',
    alt: 'Snowy peaks mirrored in Moraine Lake, with dark forest on its shore.',
  ),
  'ca-bruce-peninsula': _Picture(
    'https://commons.wikimedia.org/wiki/File:Bruce_Peninsula_National_Park,_Ontario_-_panoramio_(7).jpg',
    alt: 'A pale limestone cliff with trees above dark blue Georgian Bay.',
  ),
  'ca-cape-breton-highlands': _Picture(
    'https://commons.wikimedia.org/wiki/File:Cape_Breton_(3).jpg',
    alt: 'A wooden boardwalk leading to a lookout high above the sea.',
  ),
  'ca-elk-island': _Picture(
    'https://commons.wikimedia.org/wiki/File:Beaver_Pond_Trail_(36003633622).jpg',
    alt: 'A dark pond with lily pads between green and yellow trees.',
  ),
  'ca-forillon': _Picture(
    'https://commons.wikimedia.org/wiki/File:Cape_Bon-Ami.jpg',
    alt: 'Tall layered cliffs dropping to the sea at Cape Bon-Ami.',
  ),
  'ca-fundy': _Picture(
    'https://commons.wikimedia.org/wiki/File:Fundy_National_Park_(8083106376).jpg',
    alt: 'Dense forest running down to the Bay of Fundy under grey clouds.',
  ),
  'ca-georgian-bay-islands': _Picture(
    'https://commons.wikimedia.org/wiki/File:Beausoleil_Windswept_Pines.jpg',
    alt: 'Wind-bent pines on the bare rock of Beausoleil Island.',
  ),
  'ca-glacier': _Picture(
    'https://commons.wikimedia.org/wiki/File:Eagle_Peak_and_Mount_Sir_Donald.jpg',
    alt: 'Steep, snowy peaks above a forested valley with a road.',
  ),
  'ca-grasslands': _Picture(
    'https://commons.wikimedia.org/wiki/File:Grasslands_(14414427127).jpg',
    alt: 'Green hills with patches of yellow flowers, and two bison far off.',
  ),
  'ca-gros-morne': _Picture(
    'https://commons.wikimedia.org/wiki/File:Western_Brook_Pond_Newfoundland_Canada_DSC_6405.jpg',
    alt:
        'Western Brook Pond with its stony shore, and the cliffs of its '
        'fjord behind.',
  ),
  'ca-gulf-islands': _Picture(
    'https://commons.wikimedia.org/wiki/File:Trees_during_the_sunset_in_Gulf_Islands_National_Park_Reserve,_Sidney_Island,_BC,_Canada.jpg',
    alt: 'An arbutus tree in golden light beside calm water.',
  ),
  'ca-gwaii-haanas': _Picture(
    'https://commons.wikimedia.org/wiki/File:Gwaii_Haanas_(28724808792).jpg',
    alt: 'Forested islands mirrored in calm blue water.',
  ),
  'ca-ivvavik': _Picture(
    'https://commons.wikimedia.org/wiki/File:Stegosaurus_Ridge,_Ivvavik_National_Park,_YT.jpg',
    alt: 'A jagged dark ridge above spruce forest.',
  ),
  'ca-jasper': _Picture(
    'https://commons.wikimedia.org/wiki/File:Spirit_Island,_Maligne_Lake,_Jasper_NP.jpg',
    alt:
        'Small, tree-covered Spirit Island in Maligne Lake, with mountains '
        'around it.',
  ),
  'ca-kejimkujik': _Picture(
    'https://commons.wikimedia.org/wiki/File:Big_Dam_Lake_Trail_-_Kejimkujik_National_Park_7.jpg',
    alt: 'A wooden walkway leading through green shrubs to a lake.',
  ),
  'ca-kluane': _Picture(
    'https://commons.wikimedia.org/wiki/File:Evening_on_Kathleen_Lake.jpg',
    alt:
        'Waves and driftwood on the stony shore of Kathleen Lake, with '
        'mountains behind.',
  ),
  'ca-kootenay': _Picture(
    'https://commons.wikimedia.org/wiki/File:Floe_Lake,_British_Columbia,_Canada.jpg',
    alt:
        'The rock wall above blue Floe Lake, seen across a meadow with '
        'young trees.',
  ),
  'ca-kouchibouguac': _Picture(
    'https://commons.wikimedia.org/wiki/File:Boardwalk_from_Kellys_Beach,_Kouchibouguac_National_Park,_NB_(28494109257).jpg',
    alt: 'A long boardwalk over the dunes and lagoon at Kellys Beach.',
  ),
  'ca-la-mauricie': _Picture(
    'https://commons.wikimedia.org/wiki/File:Wapizagonke_Lake_in_the_Mauricie_National_Park,_Quebec,_Canada.jpg',
    alt: 'Long Wapizagonke Lake winding between forested hills.',
  ),
  'ca-mingan-archipelago': _Picture(
    'https://commons.wikimedia.org/wiki/File:%C3%8Ele_Nue_de_Mingan.JPG',
    alt: 'A tall pillar of orange and grey limestone topped with plants.',
  ),
  'ca-mount-revelstoke': _Picture(
    'https://commons.wikimedia.org/wiki/File:Lake,_Mount_Revelstoke_National_Park_20240825_1.jpg',
    alt: 'A small mountain lake with fir trees mirrored in it.',
  ),
  'ca-naatsihchoh': _Picture(
    'https://commons.wikimedia.org/wiki/File:N%C4%B1onep%27ene_Lake_in_Naats%27ihch%27oh.jpg',
    alt: 'Bare mountains mirrored in a calm, clear lake.',
  ),
  'ca-nahanni': _Picture(
    'https://commons.wikimedia.org/wiki/File:Nahanni_-_VirginiaFalls.jpg',
    alt:
        'Virginia Falls dropping on both sides of a tall rock, with a '
        'rainbow at its foot.',
  ),
  'ca-pacific-rim': _Picture(
    'https://commons.wikimedia.org/wiki/File:Looking_back_over_Long_Beach_(48832887943).jpg',
    alt: 'Long Beach with driftwood, rocks and forest along its edge.',
  ),
  'ca-pituamkek': _Picture(
    'https://commons.wikimedia.org/wiki/File:Hog_Island_south,_Pituamkek_National_Park_Reserve,_PEI_2025.jpg',
    alt: 'The low, wooded dunes of Hog Island, seen across grey water.',
  ),
  'ca-point-pelee': _Picture(
    'https://commons.wikimedia.org/wiki/File:Point_Pelee_Boardwalk,_January_2018.jpg',
    alt: 'A boardwalk beside a frozen channel through golden marsh.',
  ),
  'ca-prince-albert': _Picture(
    'https://commons.wikimedia.org/wiki/File:PANP_IMG_0065_(27088551382).jpg',
    alt: 'A river running through grass and spruce forest.',
  ),
  'ca-prince-edward-island': _Picture(
    'https://commons.wikimedia.org/wiki/File:Prince_Edward_Island_National_Park_09.jpg',
    alt: 'Red sandstone cliffs with grass on top, above the sea.',
  ),
  'ca-pukaskwa': _Picture(
    'https://commons.wikimedia.org/wiki/File:Pukaskwa_National_Park_southern_headland_trail.JPG',
    alt: 'Forest and a blue inlet seen from the Southern Headland Trail.',
  ),
  'ca-qausuittuq': _Picture(
    'https://commons.wikimedia.org/wiki/File:Peary_caribou_-_looking_west_towards_Evan%27s_Bay.jpg',
    alt: 'Two white Peary caribou on bare brown tundra.',
  ),
  'ca-quttinirpaaq': _Picture(
    'https://commons.wikimedia.org/wiki/File:Quttinirtaaq_6_1997-08-05.jpg',
    alt:
        'A bare river valley between snow-dusted mountains, with a glacier '
        'behind.',
  ),
  'ca-riding-mountain': _Picture(
    'https://commons.wikimedia.org/wiki/File:Deep_Lake_-_Riding_Mountain_National_Park.JPG',
    alt: 'A small jetty on Deep Lake, with forest on the far shore.',
  ),
  'ca-sable-island': _Picture(
    'https://commons.wikimedia.org/wiki/File:Stallion_and_harem_on_Sable_Island.jpg',
    alt: 'Dark wild horses grazing among grassy sand dunes.',
  ),
  'ca-sirmilik': _Picture(
    'https://commons.wikimedia.org/wiki/File:Kaparoqtalik_Glacier_1_1997-08-06.jpg',
    alt: 'A glacier running down from snowy mountains to an icy sea.',
  ),
  'ca-terra-nova': _Picture(
    'https://commons.wikimedia.org/wiki/File:Terra_Nova_National_Park,_Central_Newfoundland,_Canada.jpg',
    alt: 'Forest and a wide blue inlet under a summer sky.',
  ),
  'ca-thaidene-nene': _Picture(
    'https://commons.wikimedia.org/wiki/File:Near_Pike%27s_Portage,_Thaidene_Nene_National_Park_Reserve.jpg',
    alt: 'A rocky ridge with spruce trees above Great Slave Lake.',
  ),
  'ca-thousand-islands': _Picture(
    'https://commons.wikimedia.org/wiki/File:Landon_Bay_Lookout.jpg',
    alt: 'Wooded shores and islands in the St. Lawrence River, from a lookout.',
  ),
  'ca-torngat-mountains': _Picture(
    'https://commons.wikimedia.org/wiki/File:Nachvak_Fjord_Labrador_2008.JPG',
    alt:
        'Steep bare mountains around Nachvak Fjord, with snow on the far '
        'peaks.',
  ),
  'ca-ukkusiksalik': _Picture(
    'https://commons.wikimedia.org/wiki/File:Ukkusiksalik_NP_1.jpg',
    alt: 'The Sila River rushing from a waterfall through a rocky gorge.',
  ),
  'ca-vuntut': _Picture(
    'https://commons.wikimedia.org/wiki/File:Vontut_National_Park.jpg',
    alt:
        'Countless ponds and lakes in the green and gold wetland of Old '
        'Crow Flats, from the air.',
    author: 'Jeffrey Peter and Chris Kyrzyk',
  ),
  'ca-wapusk': _Picture(
    'https://commons.wikimedia.org/wiki/File:Wapusk_13_1996-08-12.jpg',
    alt:
        'A polar bear with her cubs in green tundra dotted with ponds, '
        'from the air.',
  ),
  'ca-waterton-lakes': _Picture(
    'https://commons.wikimedia.org/wiki/File:Waterton_1_(8047366041).jpg',
    alt: 'A broad mountain above blue Waterton Lake and its wooded shore.',
  ),
  'ca-wood-buffalo': _Picture(
    'https://commons.wikimedia.org/wiki/File:Salt_Plains,_Wood_Buffalo_National_Park.jpg',
    alt: 'White salt crust on the Salt Plains, with forest beyond.',
  ),
  'ca-yoho': _Picture(
    'https://commons.wikimedia.org/wiki/File:YohoNP.EmeraldLake.jpg',
    alt: 'Turquoise Emerald Lake among dark forest, with snowy peaks behind.',
    author: 'China Crisis',
  ),
};

Future<void> main(List<String> arguments) async {
  if (arguments.length != 1) {
    stderr.writeln('Usage: fetch_ca_park_photos.dart <downloads>');
    exitCode = 64;
    return;
  }
  final downloads = Directory(arguments.single)..createSync(recursive: true);
  final file = File(_catalog);
  final catalog = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  final client = HttpClient()..userAgent = 'wildlog-data-tool/1.0';
  final listed = await _listed(client);
  var total = 0;
  for (final park in (catalog['parks'] as List).cast<Map<String, dynamic>>()) {
    final id = park['id'] as String;
    final picture = _pictures[id];
    if (picture == null) {
      park.remove('photo');
      stdout.writeln('$id: no picture');
      continue;
    }
    final info = listed[_titleOf(picture.page)];
    if (info == null) throw StateError('${picture.page} is gone');
    final credit = _creditOf(info, picture);

    // Named by the picture, so a changed choice is fetched anew.
    final url = (info['url'] as String).split('?').first;
    final full = File('${downloads.path}/${Uri.parse(url).pathSegments.last}');
    if (!full.existsSync()) {
      await Future<void>.delayed(_pause);
      await download(client, url, full);
    }
    total += await cutPicture(full, File('$photosFolder/$id.jpg'), downloads);

    // Measured by test/features/parks/data/park_photos_test.dart, which says
    // so when a new picture needs another.
    final isDark = (park['photo'] as Map<String, dynamic>?)?['darkTop'] == true;
    park['photo'] = {
      'credit': credit,
      'alt': picture.alt,
      if (isDark) 'darkTop': true,
    };
    stdout.writeln('$id: $credit');
  }
  client.close();
  file.writeAsStringSync(
    '${const JsonEncoder.withIndent('  ').convert(catalog)}\n',
  );
  stdout.writeln('${total ~/ 1000} KB of pictures');
}

/// What Commons says about the chosen pictures, by title. One question is
/// enough for 50 of them.
Future<Map<Object?, Map<String, dynamic>>> _listed(HttpClient client) async {
  final response = await fetch(
    client,
    Uri.https('commons.wikimedia.org', '/w/api.php', {
      'action': 'query',
      'format': 'json',
      'formatversion': '2',
      'prop': 'imageinfo',
      'iiprop': 'url|extmetadata',
      'iiextmetadatafilter': 'LicenseShortName|Artist|Attribution',
      'titles': _pictures.values.map((it) => _titleOf(it.page)).join('|'),
    }),
  );
  final answer =
      jsonDecode(await utf8.decodeStream(response)) as Map<String, dynamic>;
  final query = answer['query'] as Map<String, dynamic>;
  return {
    for (final page in (query['pages'] as List).cast<Map<String, dynamic>>())
      if (page['imageinfo'] case [final Map<String, dynamic> info])
        page['title']: info,
  };
}

String _titleOf(String page) =>
    Uri.decodeComponent(page.split('/wiki/').last).replaceAll('_', ' ');

/// Who made the picture and under which licence it is, as the licence asks.
String _creditOf(Map<String, dynamic> info, _Picture picture) {
  final metadata = info['extmetadata'] as Map<String, dynamic>;
  String read(String key) {
    final field = metadata[key] as Map<String, dynamic>?;
    return '${field?['value'] ?? ''}'
        .replaceAll(RegExp('<[^>]*>'), '')
        .replaceAll('&amp;', '&')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  final licence = read('LicenseShortName');
  if (!_free.hasMatch(licence)) {
    throw StateError('${picture.page} is under "$licence"');
  }
  // An author who asks for a certain credit gets it. Pictures from Flickr also
  // name the author's home town, which is no part of the name.
  final asked = read('Attribution');
  final author =
      picture.author ??
      (asked.isEmpty ? read('Artist') : asked).split(' from ').first;
  if (author.isEmpty) throw StateError('${picture.page} names no author');
  return '$author / $licence';
}
