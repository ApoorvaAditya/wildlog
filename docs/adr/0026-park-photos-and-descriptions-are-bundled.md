# 26. Park photos and descriptions are bundled

Status: accepted.

## Context

A park's page shows a picture and a few words about the park. They could be
fetched from the National Park Service's API as the page opens, which needs
a key, a network and a cache, and would leave a page bare the first time it
is opened with no signal, as is usual in a park.

## Decision

- The words and the picture's facts are part of the park data file:
  `description` and `photo` (`credit` and `alt`) on each park.
- The picture is `assets/parks/photos/<park id>.jpg`, 1200 x 800. It is
  named by the park's id, so the data file holds no paths.
- Both are optional. A park without them, or whose file is missing or
  cannot be decoded, has a page without a picture.
- A picture is never shown without its credit and its description for
  screen readers: `ParkPhoto` cannot be built without both.
- The words are English, as park names are (ADR 19), and are tagged so for
  screen readers.

## Consequences

- Pages work offline from the first start, and no API key ships in the app.
- The app grows by the size of the pictures, about 65 files for the United
  States. Keep each file small.
- New or better pictures reach users with an app update.
