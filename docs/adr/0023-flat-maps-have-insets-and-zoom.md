# 23. Flat maps have insets and zoom

Status: accepted. Extends [18](0018-park-list-is-data-map-outlines-are-code.md)
and [19](0019-countries-are-data.md).

## Context

The US map was one Albers USA drawing. Alaska was small in its corner, the
parks of American Samoa and the Virgin Islands were only chips under the map,
and on a phone the pins of Utah or the Sierra Nevada lie a few pixels apart.

## Decision

- A `CountryMap` has a main `MapArea` and a list of `MapInset`s. An area is
  its outlines, the projection they were drawn with and the window that shows.
  A park goes on the first area that has its place. Widgets draw whatever
  areas there are; nothing in them is about the US.
- A park on no area is still listed as a chip under the maps.
- The 48 states come already projected from us-atlas. The insets are seen much
  closer, so their outlines come from the Census Bureau's 1:500k file, and
  `tool/generate_us_map.dart` projects them with the same `UsProjections`
  that place the pins.
- An inset frames what matters rather than the whole territory: American
  Samoa is Tutuila and Aunu'u. With Manu'a, 100 km east, Tutuila would be a
  fifth as wide, and the pin is on Tutuila.
- What a map shows is a `MapCamera`, a value that can't leave the map. Pins,
  borders and the tap radius are in screen pixels, so zooming pulls crowded
  parks apart. `InteractiveViewer` scales what it shows, pins included.
- The map lies in a page that scrolls. While the whole map shows, one finger
  is the page's. Two fingers, or one on a zoomed map, are the map's: a
  `ScaleGestureRecognizer` of our own claims them before the page does.
- There are no zoom buttons. A double tap zooms in, and on a zoomed map goes
  back to all of it; that or pinching out gives the page its finger back. An
  inset with one park is a button as a whole; one with more offers its parks
  as screen reader actions.

## Consequences

- A tap on the map waits for a second one (300 ms) before it opens a park.
- Moving the camera only repaints: paths are made once per area.
- The shared picture (`MapPoster`) draws the same areas with the same painter,
  without the gestures.
