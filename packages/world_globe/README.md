# world_globe

Apple's realistic globe with coloured land, for iOS 17 and macOS 14 or newer.
Everything people see of the globe is MapKit's. This package adds one thing:
**a whole new set of colours shows within a frame or two**, however many
countries change.

It knows nothing about parks or countries. It comes from Visado, where it
was written. 100% test coverage of the Dart code
is enforced by `tool/check_packages.dart`.

## What it gives you

- `GlobeLand`: shapes made of polygons with holes, and dots with a radius in
  metres. Make it once; it never changes.
- `GlobeLook`: fill, border, border width, and whether the border lies above
  the others. One for each shape, then one for each dot.
- `WorldGlobe`: the view. Give it another list of looks to change colours.
- `WorldGlobeController`: `move` to a `GlobeCamera`, or `zoom`.

## How colours change together

MapKit paints overlays into the tiles of the globe one by one, and shows each
tile when it is ready. So:

1. All land is one overlay (`LandOverlay`).
2. `TileLog` remembers which tiles MapKit asked for.
3. For new looks, the tiles in sight are painted on all cores, off the main
   thread (`prepare`). Then the new overlay takes the place of the old one, and
   MapKit only has to copy finished pictures.

Of looks that come in while tiles are painted, only the last counts.

## How far the camera goes

- MapKit stretches a tile over up to twice its size before it takes a finer
  one, and the colours look hazy. `sharpDistance` is where that begins, and
  fingers cannot zoom out farther.
- A place that does not fit (`GlobeCamera.span`) gets the distance it needs, as
  far as MapKit goes. On
  iOS the map is then 1.3 times as large as the screen and shown smaller, which
  makes MapKit take finer tiles.
- `distanceToEdge` keeps MapKit from jumping away when it looks at a pole.

## Checks

```bash
packages/world_globe/tool/check_painting.sh   # needs a Mac, takes ~10 seconds
```

Paints the world on one core and on all cores and compares the pictures. Run it
after changing `Land.swift` or `LandOverlay.swift`: Core Graphics mixes up
colours between threads when shapes are filled in the usual way (see `Ink`).
