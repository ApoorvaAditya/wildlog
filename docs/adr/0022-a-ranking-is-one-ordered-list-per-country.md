# 22. A ranking is one ordered list per country

Status: accepted.

## Context

The user puts the parks of a country in their own order. The old tracker
stored a rank number on each park, which lets two parks share a number and
leaves gaps, and every reorder rewrites many records. Sync is to come, and it
keeps the latest edit.

## Decision

- A ranking is an ordered list of park ids, best first, with one
  `updatedAt`. A park's rank is its place in the list, so a shared rank or a
  gap cannot be written.
- One ranking per country, keyed by its ISO 3166-1 code. The parks feature's
  `Country` also needs the country's name, which belongs to the park files,
  so the ranking keeps a `CountryCode` of its own.
- All rankings are one JSON value under the key `rankings` in the
  `park_rankings` store (ADR 6), in the `user` scope:
  `{"rankings": {"US": {"parkIds": ["zion"], "updatedAt": "..."}}}`, with the
  time in UTC. A change of shape appends a migration to the namespace.
- Only the parks the user adds are ranked. The others are listed below the
  ranking in name order. (In the tracker, one drag ranked every park on
  screen.)
- Ids of parks that the catalog no longer has stay stored and take no place
  on screen. Moves are therefore said as "in front of this park", never as a
  position number.
- A change that cannot be saved is taken back and reported. An unreadable
  ranking is replaced by the next change; a store that cannot be read is
  never written.

## Consequences

- Sync merges a country's ranking as a whole: the later `updatedAt` wins.
  Reordering on two offline devices keeps one of the two orders, and the other
  device's edit is lost. Merging ranks park by park would instead give shared
  ranks and gaps.
- Removing every park leaves an empty list with its time, so that the removal
  can win over an older ranking elsewhere.
- A park that comes back to the catalog gets its place back.
