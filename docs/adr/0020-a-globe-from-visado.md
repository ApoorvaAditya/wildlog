# 20. A globe from Visado

Status: superseded (Dec 31, 2026): the globe was removed at the user's request; the home screen is the flat map again, with insets for the parks off it. Extended [19](0019-countries-are-data.md).

## Context

The flat US map has insets for Alaska and Hawaii and cannot show American
Samoa or the Virgin Islands at all, and every other country would need a
projection of its own. Visado already has a globe that works on every
platform Wildlog ships to.

## Decision

- The home screen opens on a globe. The flat map, where a country has one,
  and the list are the other views.
- On iOS and macOS the globe is Apple's, through the `world_globe` package,
  copied from Visado with one change: it takes gesture recognizers, so it
  turns under a finger inside the scrolling home screen. Elsewhere it is a
  page in `assets/globe/` with MapLibre GL JS and NASA's Black Marble
  picture, in a web view or, on web, in a frame (`GlobeFrame`). Everything
  the page needs ships with the app, so it works offline.
- The globe shows a dot per park in its status colours, at night whatever
  the app's theme. It has no country shapes, so it needs nothing per
  country: `ParkGlobeLayout` looks at the middle of most parks.
- A tap comes back as a position, and `ParkGlobeLayout.parkAt` finds the
  park, so both globes follow one rule.
- Tests replace the web view with `FakeGlobe` and the native view with a
  mocked platform view channel.

## Consequences

- Minimum versions are iOS 17 and macOS 14.
- The app is about 2.2 MB larger (MapLibre and the night picture).
- Apple's globe loads its pictures from the network. Offline, the flat map
  and the list still work there.
