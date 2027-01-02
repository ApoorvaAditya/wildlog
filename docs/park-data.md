# Park data and the map

## The park data

The app is built for any country; the US and Canada ship so far. Adding a
country is a data change, plus a flat map if it should have one (see below).

- `assets/parks/index.json` lists the countries, in the order the app offers
  them. The first is the one the app opens on.
- `assets/parks/<country code>.json` lists the parks of one country.

Both are bundled with the app and read through `AssetReader`, so the app
never shows an empty park list. The plan is to also publish the same files
at a fixed address and fetch them with the offline fallback of
`fetchWithFallback`, so a new park (like Chiricahua in October 2026) or a
new country reaches users without an app update; the bundled copies then
stay as the first-run fallback.

```json
{
  "schemaVersion": 1,
  "countries": [{ "code": "US", "name": "United States" }]
}
```

```json
{
  "schemaVersion": 2,
  "country": "US",
  "kind": "nationalPark",
  "updated": "2026-12-29",
  "parks": [
    {
      "id": "zion",
      "name": "Zion",
      "sources": { "nps": "zion" },
      "regions": ["US-UT"],
      "location": { "lat": 37.3, "lng": -113.05 },
      "established": 1919,
      "bestMonths": [4, 5, 9, 10],
      "description": "Follow the paths where people have walked...",
      "photo": {
        "credit": "NPS Photo / Shane Carte",
        "alt": "A triangular sandstone mountain overlooks green and yellow foliage. ..."
      }
    }
  ]
}
```

- A country `code` is ISO 3166-1 alpha-2; `name` is its English name.
- `id` is a stable slug: statuses and visits refer to it, so never change
  one once shipped. Ids must be unique across all countries; give parks
  outside the US a country prefix, such as `ca-banff`.
- `regions` are ISO 3166-2 codes of the park's own country (`US-UT`,
  territories included: `US-AS`, `US-VI`). The app writes the part after
  the dash next to the park's name.
- `designation` is written only for a park that is not plainly a "National
  Park": `nationalParkAndPreserve`, `nationalParkOf` ("National Park of
  American Samoa"), `nationalAndStateParks` ("Redwood National and State
  Parks"), `nationalParkReserve` ("Nahanni National Park Reserve") or
  `nationalParkAndReserve` ("Kluane National Park and Reserve"). It follows
  the official name (the agency's, or the law that made the park). An unknown
  value makes the park invalid.
- `sources` maps whose data to the park's id there. `nps` is the US
  National Park Service's park code, which the descriptions and pictures are
  fetched by (Sequoia and Kings Canyon share `seki`). `pc` is Parks Canada's:
  the last part of the park's address on parks.canada.ca.
- `location` is a point the pin can stand on; for parks that are mostly
  water it is the main visitor area.
- `bestMonths` are rough suggestions, not agency data.
- `description` and `photo` are optional, in English. A `description` is 1
  to 2000 characters; `photo.credit` and `photo.alt` (what the picture
  shows, for screen readers) are 1 to 500 each, and both are required when
  `photo` is written. `photo.darkTop` is `true` for a picture whose upper
  part is so dark that the status bar needs white icons on it;
  `test/features/parks/data/park_photos_test.dart` measures the files and
  names those that say it wrong.
- The picture of a park with a `photo` is
  `assets/parks/photos/<id>.jpg`, 1200 x 800. A missing file leaves the page
  without a picture (ADR 26).
- An app refuses a park file of another `schemaVersion` and an index of a
  newer one, and leaves out (and logs) any park or country with an invalid
  field rather than hiding the others.

`test/features/parks/data/bundled_parks_test.dart` checks the index and
every country's file: every park valid, ids unique across countries, every
region of a mapped park outlined, the 65 US parks with their Park Service
codes and the 48 Canadian parks with their designations.

## The parks of Canada

- The list is [Parks Canada's own](https://parks.canada.ca/pn-np), read on
  Jan 1, 2027: 37 national parks and 11 national park reserves. Rouge National
  Urban Park and the marine conservation areas are left out. That page does not
  list Pituamkek yet, whose
  [own page](https://parks.canada.ca/pn-np/cnpn-cnnp/pituamkek) calls it the
  48th national park.
- A reserve is run as a national park while an Indigenous land claim is open,
  so it counts as one (ADR 31). Its sign says "National Park Reserve".
- `established` is the year Parks Canada calls the place's establishment, as a
  park or as the reserve it was first. Parks were often agreed on, opened and
  written into law in different years, so other sources differ. La Mauricie is
  the closest call: it counts its birthdays from 1970, the year of the
  agreement, and became a national park by law in 1977.
- The descriptions are our own words, checked against Parks Canada and
  Wikipedia.
- Names keep Parks Canada's spelling, in composed form (NFC). Search and
  sorting ignore the accents. The app's fonts have every letter but the raised
  `ᵁ` of Akami-Uapishkᵁ-KakKasuak-Mealy Mountains, which is left to the
  system's fonts: those of iOS 26.5 and Android's Roboto have it. Tests draw a
  box, as they have no system fonts.

## Descriptions and pictures

### The United States

Both come from the [National Park Service
API](https://www.nps.gov/subjects/developer/api-documentation.htm) (the
`parks` endpoint, looked up by `sources.nps`), fetched on Jan 1, 2027.
`tool/fetch_park_photos.dart` downloads the chosen pictures, cuts them and
writes them and the text into the repository. It needs macOS for `sips`. The
key is yours (or `DEMO_KEY`, which allows only a few calls an hour) and never
goes into the repository:

```bash
curl "https://developer.nps.gov/api/v1/parks?limit=500&api_key=$NPS_KEY" \
  -o /tmp/nps/parks.json
fvm dart run tool/fetch_park_photos.dart /tmp/nps/parks.json /tmp/nps/full
```

- The description is the Service's text with only the whitespace cleaned.
  Sequoia and Kings Canyon are one unit (`seki`) to the Service, so both carry
  the same text, which is about the two together. Ocmulgee Mounds' text still
  calls it a National Historical Park. The API has no description for
  Yellowstone, so the script holds the one on
  [its page](https://www.nps.gov/yell/index.htm).
- The credit is kept as given. The alternative text is the Service's, with a
  capital and a full stop; the script replaces those that said too
  little, described something else or had a typo (American Samoa, Biscayne,
  Channel Islands, Grand Canyon, Hot Springs, New River Gorge, Ocmulgee
  Mounds, Redwood and Saguaro).
- Pictures show the park's landscape and are credited to the Park Service,
  whose own work is public domain. A credit naming NPS does not prove a
  staff photographer took it: Everglades' picture is from a park photo contest
  (`NPS Photo by Nathanael Hartman`), so check its rights before publishing.
  Pictures for Channel Islands and Sequoia come from the Service's photo
  galleries, as the ones the `parks` endpoint lists did not fit.
- Black Canyon of the Gunnison, Death Valley and Kings Canyon have originals
  a little smaller than 1200 x 800 and are scaled up.

### Canada

The pictures come from [Wikimedia Commons](https://commons.wikimedia.org),
fetched on Jan 1, 2027. `tool/fetch_ca_park_photos.dart` holds the page of each
one, asks Commons for its author and licence, and downloads and cuts it:

```bash
fvm dart run tool/fetch_ca_park_photos.dart /tmp/commons
```

- The tool refuses a licence other than public domain, CC0, CC BY and
  CC BY-SA. The credit is the author and the licence, such as
  "Jakub Fryš / CC BY-SA 4.0" (ADR 31).
- Every picture is scaled and cut to 1200 x 800 and changed in no other way.
  A cut picture stays under its own licence, whatever the licence of the app's
  code.
- The alternative text is ours.
- Tuktut Nogait has no picture: Commons has only two of it, both too small.
- Commons answers few requests a minute. The tool waits as long as it is asked
  to, so a first run can take an hour.

## The flat map

A flat map needs its own projection, so it is code: `CountryMap.of` in
`lib/features/parks/presentation/map/country_map.dart` returns one for the
US (`UsMap`) and Canada (`CanadaMap`) and none for any other country, whose
parks are then shown as a list. Outlines are keyed by ISO 3166-2 code.

A map has a main area and insets for what lies too far away (ADR 23): for the
US Alaska, Hawaii, American Samoa and the Virgin Islands. Canada needs none:
its closest pins are as far apart as the closest US ones. Each area has its
own outlines, projection and window.

The outlines are compiled into the app, so the map cannot fail to load:
`us_state_outlines.g.dart` and `ca_province_outlines.g.dart` in
`lib/features/parks/presentation/map/`.

### Outlines of the United States

Both sources are the Census Bureau's cartographic boundaries, which are public
domain:

- The 48 states and DC come from us-atlas 3.0.1 (ISC license, 2017, 1:10m).
  Its `states-albers-10m.json` has them already projected with d3's
  `geoAlbersUsa` into a 975 x 610 viewport.
- The insets come from `cb_2025_us_state_500k` (1:500k), cut and simplified
  with mapshaper, and projected by the tool.

The exact commands to download, convert and regenerate are at the top of
`tool/generate_us_map.dart`.

### Outlines of Canada

The provinces and territories come from Natural Earth's 1:10m
`admin_1_states_provinces_lakes`, which is public domain and leaves the big
lakes out of the land. They are drawn in a Lambert conformal conic projection,
as Canada's own maps usually are, and simplified with mapshaper. The commands
are at the top of `tool/generate_ca_map.dart`.

### Pins

Pins are projected at runtime by `UsProjections` and `canadaProjection`, which
the tools use too. A test checks that every park's pin lands in (or, for parks
that are mostly water, right next to) one of its states or provinces. A park that is on no area is listed
as a chip under the maps.
