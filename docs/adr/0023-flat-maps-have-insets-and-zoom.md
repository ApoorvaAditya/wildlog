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
- The outlines of the two territories are projected by
  `tool/generate_us_map.dart` with the same `UsProjections` that place the
  pins, from the unprojected file of the same us-atlas package: its Albers
  file leaves the territories out.
- What a map shows is a `MapCamera`, a value that can't leave the map. Pins,
  borders and the tap radius are in screen pixels, so zooming pulls crowded
  parks apart. `InteractiveViewer` scales what it shows, pins included.
- The map lies in a page that scrolls. While the whole map shows, one finger
  is the page's. Two fingers, or one on a zoomed map, are the map's: a
  `ScaleGestureRecognizer` of our own claims them before the page does.
- Buttons do what the gestures do. An inset with one park is a button as a
  whole; one with more offers its parks as screen reader actions.

## Consequences

- A tap on the map waits for a second one (300 ms) before it opens a park.
- Moving the camera only repaints: paths are made once per area.
- The shared picture (`MapPoster`) draws the same areas with the same painter,
  without the gestures.
