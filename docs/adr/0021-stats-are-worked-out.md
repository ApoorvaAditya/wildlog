# 21. Stats are worked out, never stored

Status: accepted.

## Context

Wildlog shows totals, milestones and a review of each year. All of it
follows from what the user already keeps: park statuses and visits. Stored
stats would have to be kept in step with every edit, on every device once
sync comes.

## Decision

- `ParkStats.of(overview, visits)` works everything out for the country on
  the home screen, each time the stats under the map build with new data. Visits
  to parks of other countries are left out.
- A visit belongs to the year it started in. A park is new in the year of
  its first visit. Nights are a visit's days less one.
- Milestones are rules in code (`Milestone.all`): parks visited at 1, 10, 25
  and 50 (when the country has more) and every park, every park completed,
  stamps, magnets and nights. They have no dates, since a status can be set
  without a visit.
- Distances come from hikes with GPX stats. They are in miles and feet in
  regions that hike in miles (the US, Liberia, Myanmar), otherwise in
  kilometers and meters. With no region in the locale, the parks' country
  decides.

## Consequences

- Nothing to migrate or sync for stats; a changed visit changes them at
  once.
- Distance totals stay hidden until GPX import gives hikes their stats.
- The map tab's share button shares a picture of the map (`MapPoster`,
  drawn with the same painters as the home map) through the opt-in
  `app_share` package, which now takes PNG images. The picture is drawn off
  screen when asked for, 360 wide at 3x, whatever the device. A country
  without a flat map shares its list of parks with their marks instead.
