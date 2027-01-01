# 18. The park list is data; the map's outlines are code

Date: 2026-12-29

## Status

Accepted

## Context

Wildlog logs visits to US national parks. The list of parks changes (the
64th, Chiricahua, was added in October 2026) and the app should grow to
other countries. The home screen is a map of the US with a pin per park.

## Decision

- Parks come from a data file per country (`assets/parks/us.json`), decoded
  through DTOs into always-valid `Park`s. A park with a bad field is left
  out and logged; the rest still show. Publishing the file for the app to
  fetch is the next step, with the bundled copy as fallback.
- The state outlines are generated Dart constants (from Census Bureau
  boundaries, see ADR 23), not an asset read at runtime: geometry never changes with the
  park list, and as code it cannot fail to load.
- The user's status per park is stored with the time it was set, so sync can
  keep the latest edit.

## Consequences

- A new park is a data change, not a code change.
- The map is drawn with a `CustomPainter`, no map SDK, tiles or network.
- Regenerating the outlines needs the Census Bureau's files and
  `tool/generate_us_map.dart` (see `docs/park-data.md`).
