# 19. Countries are data

Status: accepted. Extends [18](0018-park-list-is-data-map-outlines-are-code.md).

## Context

Wildlog starts with the 64 US national parks, but it should work for any
country. The first model was US-only: a `Country` enum with one value, a
`UsRegion` enum of states and a `NpsCode` value. Each new country would have
needed code in the domain, the data layer and the screens.

## Decision

- `Country` is a value object (ISO 3166-1 alpha-2 code and English name)
  read from `assets/parks/index.json`. The app opens on the first country of
  the index and offers a choice when there is more than one.
- A park's regions are ISO 3166-2 codes (`RegionCode`) of its own country.
- A park's ids in other data are `SourceId`s: a source such as `nps` and the
  id there. Nothing in the domain is about the US Park Service.
- Park ids are unique across countries, because statuses and visits are
  keyed by them. A test checks the bundled files.
- A flat map is code (`CountryMap`), one per country that has one. A country
  without one shows its parks as a list.

## Consequences

- Adding a country is a new entry in the index, a park file and, if wanted,
  a flat map. No domain or screen code changes.
- The park file format is version 2. A version 1 file is refused.
- The US map stays the only flat map. A globe, which needs no projection per
  country, can show every country.
