# Park data and the map

## The park data file

`assets/parks/<country code>.json` (only `us.json` so far) lists every park
of a country. It is bundled with the app and read through `AssetReader`, so
the app never shows an empty park list. The plan is to also publish the same
file at a fixed address and fetch it with the offline fallback of
`fetchWithFallback`, so a new park (like Chiricahua in October 2026) reaches
users without an app update; the bundled copy then stays as the first-run
fallback.

```json
{
  "schemaVersion": 1,
  "country": "US",
  "kind": "nationalPark",
  "updated": "2026-12-29",
  "parks": [
    {
      "id": "zion",
      "name": "Zion",
      "npsCode": "zion",
      "states": ["UT"],
      "location": { "lat": 37.3, "lng": -113.05 },
      "established": 1919,
      "bestMonths": [4, 5, 9, 10]
    }
  ]
}
```

- `id` is a stable slug: statuses and visits refer to it, so never change
  one once shipped.
- `npsCode` is the Park Service's park code, for photos and descriptions
  from the Park Service's data later. Sequoia and Kings Canyon share `seki`.
- `states` are USPS codes, territories included (`AS`, `VI`).
- `location` is a point the pin can stand on; for parks that are mostly
  water it is the main visitor area.
- `bestMonths` are rough suggestions, not Park Service data.
- An app refuses a file with a higher `schemaVersion` than it understands,
  and leaves out (and logs) any park with an invalid field rather than
  hiding the others.

`test/features/parks/data/bundled_parks_test.dart` checks that every park is
valid and that there are 64, each once.

## The map

The state outlines are compiled into
`lib/features/parks/presentation/map/us_state_outlines.g.dart`, so the map
cannot fail to load. They come from us-atlas 3.0.1 (ISC license, derived
from the Census Bureau's 2017 cartographic boundaries), already projected
with d3's `geoAlbersUsa` into a 975 x 610 viewport. To regenerate:

```bash
npm pack us-atlas@3.0.1 && tar xzf us-atlas-3.0.1.tgz
fvm dart run tool/generate_us_map.dart package/states-albers-10m.json
```

Pins are projected at runtime by `AlbersUsaProjection`, a port of the same
projection. A test checks that every park's pin lands in (or, for parks that
are mostly water, right next to) one of its states. Parks the projection
cannot place, such as American Samoa and the Virgin Islands, are listed as
chips under the map.
