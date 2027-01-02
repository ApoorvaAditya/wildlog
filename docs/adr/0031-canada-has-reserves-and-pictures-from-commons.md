# 31. Canada has reserves, a map and pictures from Commons

Status: accepted. Extends [19](0019-countries-are-data.md),
[23](0023-flat-maps-have-insets-and-zoom.md) and
[26](0026-park-photos-and-descriptions-are-bundled.md).

## Context

Canada is the second country. Three things differ from the United States.
Parks Canada runs 37 national parks and 11 national park reserves, places run
as national parks while an Indigenous land claim is open. It has no open
source of pictures: its own are under Crown copyright. And the country is
wide and far north, where the Albers projection of the US map looks odd.

## Decision

- A reserve counts as a park, as Parks Canada itself counts 48. What it is
  called is a `ParkDesignation`, shown in the sign lettering. Marine
  conservation areas and the national urban park are other kinds of place and
  are left out.
- Pictures come from Wikimedia Commons, under public domain, CC0, CC BY or
  CC BY-SA only. `photo.credit` holds the author and the licence's short name,
  so the credit line of the park page gives both. The page of each picture is
  kept in `tool/fetch_ca_park_photos.dart`.
- A park without a good free picture has none. A picture of some other place
  would be wrong, and the page works without one.
- Canada has a flat map in a Lambert conformal conic projection, with no
  insets: its closest pins are as far apart as the closest US ones.

## Consequences

- Pictures under CC BY-SA keep that licence inside the app, cut or not. The
  rest of the app is not affected.
- The credit is text. It names the licence but does not link to it or to the
  picture's page.
- The app grows by the pictures and an outline file of about 500 kB of source.
- A reserve that becomes a park only needs its `designation` removed. Its id
  stays.
