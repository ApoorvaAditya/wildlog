# Wildlog handoff (Jan 1, 2027)

This file lets a fresh Claude Code session take over Wildlog cold.

## Goal

Wildlog is Apoorva's national parks visit logger: for their own use first,
published to the App Store and Play Store later. It was built from their
Flutter DDD template (`flutter_app_template`). Platforms: iPhone, Android
and web (desktop builds exist because the template has them).

## Requirements (stated by Apoorva, Dec 29)

- Organised by country. The US and Canada, which Apoorva asked for on Jan 1.
  Countries are data, not code (ADR 19): a park list is a data file
  (`assets/parks/us.json`, `ca.json`, `docs/park-data.md`).
- Four statuses the user sets: completed, mostly complete, need to go back,
  not visited.
- Visit log per park: dates, notes, companions, activities (any,
  any time, each can hold an AllTrails link), photos (camera roll refs or a
  Google Photos album link), where they stayed, passport stamp, magnet.
- AllTrails GPX import, stats only.
- Park pages: photo and description, plus the visits. No closures.
- Stats: milestones, year in review, totals, a shareable map image.
- Home is the map with counts.
- Log only for now. (First "start fresh, no import"; on Jan 1 Apoorva asked
  for a one-time import of their spreadsheet's visits, see PR 17.)
- Same backend setup as Quotability: PocketBase, offline first, own sync,
  latest edit wins, optional sign-in.

## Decisions

- App ID: `com.apoorvaaditya.wildlog` (dev flavor `.development`). Apoorva
  said keep it.
- Countries are data (ADR 19). Map outlines are code, park list is data
  (ADR 18). Canada has 48 parks, 11 of them reserves, and its pictures come
  from Wikimedia Commons (ADR 31).
- Merging: Apoorva does not review PRs; they review the app at the end.
  Merge each PR once checks pass. Since Dec 31: rebase onto main first,
  squash-merge with a conventional-commit PR title, delete the branch after.
  (Branch delete through the API was refused from the cloud session, so
  old merged branches are still on GitHub: `wildlog-scaffold`, `-visits`,
  `-countries`, `-globe`, `-stats`, `-ci-linux-build`, `-share-map`. Turning
  on GitHub's "Automatically delete head branches" covers future ones.)
- New packages need Apoorva's yes. Approved and in use: the template's
  pubspec packages, mason, `share_plus` (through the template's `app_share`
  package). The globe's `webview_flutter`, `pointer_interceptor`, `web`,
  MapLibre GL JS and the NASA night image were approved, then removed with
  the globe in PR 12.
- GPX import is ON HOLD (needs the `gpx` package; Apoorva said "Add share
  sheet for now").
- NPS photos and descriptions are bundled (ADR 26), fetched once with the
  public demo key; no key from Apoorva is needed.
- Anything Apoorva asks to see first is built on its own branch and kept off
  main until they pick.
- PocketBase sync and sign-in: not started (needs the `pocketbase` package,
  ask first).
- Theme switch: remove from settings (done in PR 12). The theme follows the
  system; the design is dark-first.
- Design page (Wildlog app design): https://claude.ai/artifact/ByF83eas1tPDRE8dspuf3K
  The Dec 30 "polish pass" on that page was cancelled by Apoorva ("hold of
  on the new design"). Use the page only as the reference for the visit
  form (item 10 below). A bolder redesign comes later, after Apoorva
  reviews the app.
- The old tracker `docs/reference/national-parks-tracker.html` is the
  reference for the bottom bar's Map, Ranking and Calendar views. Its
  cloud sync settings are empty; it holds no keys.

## Architecture (short)

Read `README.md`, `docs/architecture.md` and `docs/adr/` (ADRs 1 to 30;
ADR 20, the globe, is superseded). Key points:

- Pub workspace, DDD layers per feature under `lib/features/<feature>/`
  (`domain`, `application`, `data`, `presentation`).
- fpdart `Either`/`Option`; freezed value objects with `_internal` and
  static `create`/`of`; no `!`, no `as`, no `throw`, no StatefulWidget, no
  hard-coded colours (footgun tests in `test/` enforce these).
- injectable/get_it, bloc, flutter_hooks, go_router_builder typed routes,
  Dart 3.14 `const new(...)` constructors, the `material_ui` and
  `cupertino_ui` imports, ARB l10n in `en` and `es`.
- Checks: 100% coverage (`dart run tool/check_coverage.dart
  coverage/lcov.info 100 packages/` and `tool/check_packages.dart`),
  Alchemist goldens, a pseudo-localization test at 2x text in both
  directions, integration test on Linux in CI.
- After changing ARB files: `flutter gen-l10n`, then
  `dart run tool/pseudo_localizations.dart`.
- After `dart run build_runner build` at the root, restore
  `packages/*/lib/di/*.module.dart` (it reformats them).
- `app_desktop_shell` package checks need GTK headers; they fail on a
  machine without them and pass in CI.
- CI (`.github/workflows/ci.yml`): `verify`, `integration` (Linux, with a
  gnome-keyring set up so `flutter_secure_storage` works), and on pushes to
  main a `build` job for web, Android, Linux, Windows, macOS, iOS.

## Built and merged

| PR | What |
|----|------|
| 5 | Scaffold: home map and counts, park list, park page with status, 64-park data file, design tokens and fonts, CI fixes |
| 6 | Visit log (add, edit, delete visits with all the fields above) |
| 7 | Countries as data, US only |
| 8 | Night globe (since removed in PR 12) |
| 9 | Stats: totals, milestones, each year (ADR 21) |
| 10 | CI: libcurl for the Linux build |
| 11 | Share a picture of the map |
| 12 | Globe removed, Ocmulgee Mounds added (65 parks), parks visited leads, four status cards, theme switch removed |
| 1 to 4 | Dependabot: Gradle 9.9.4, Android plugin 9.5.3, Kotlin 2.5.0, GitHub Actions |
| 13 | The shell: contour backdrop, tab bar, header, add button with park picker, stats under the map (see below) |
| 14 | Inset maps and zoom, the ranking, the calendar, the ticket visit form, "National Park" lettering (see below) |
| 15 | The Jan 1 feedback list (see below) |
| 16 | Status bar on home, milestone pictures, stamp animation, year switch |
| 17 | The second Jan 1 feedback list (see below) |
| 18 | Passport stats, photo-stamp years, visits trail with "Next time", plain strip above the park photo |
| 19 | Photo behind the status bar again, its credit at the foot of the page |
| 20 | Stats stamped straight on the ground, years that open smoothly, milestones off the home page for now |
| 21 | Park photo sharp up to the top edge, no blur behind the status bar; a lock on the ranking |

## The shell (PR 13)

- `ContourBackdrop` (`lib/design_system/`) is the ground of every screen;
  Scaffolds and app bars are transparent over it. It and the app bar theme
  set the status bar icons (`AppTheme.overlayStyle`).
- `FieldTabBar` is the rounded bar with the add button. `MainScaffold` puts
  it under a header (country, app name, settings) for each `MainTab`: Map,
  Ranking and Calendar.
- The add button opens `ParkPicker`, then the new-visit form.
- `HomeView` is counts, map (or list) and `StatsSection`; there is no stats
  screen or map/list switch any more.
- Park pages and visit forms are opened with `push`, so that back returns
  to the tab they were opened from.

## Map, ranking, calendar, permit (PR 14)

- Insets (Alaska, Hawaii, American Samoa, Virgin Islands) are data on
  `CountryMap`; `tool/generate_us_map.dart` makes the outlines (ADR 23).
  `ZoomableParkMap` zooms 1x to 8x by pinch or double tap.
- `lib/features/ranking` stores one ordered list per country (ADR 22) and
  shows every visited park (ADR 25).
- `lib/features/calendar` is worked out from the visits and stores nothing.
  A park's colour comes from its id (`lib/theme/park_colors.dart`).
- The visit form is a permit with its own theme, `AppTheme.ticket`; its
  controls are drawn by Flutter (ADR 24).
- `ParkSignName` sets the official designation in Yellowtail (Apache 2.0).
  Parks that are not plainly "National Park" say so in `us.json`.

## Jan 1 feedback (PR 15)

- `MainScaffold` takes `slivers`; its header scrolls away with them. Gaps
  come from `AppSpacing`, whose comments say which gap goes where.
- `EvenGrid` fills every row; `AppCard`, `SectionHeading`,
  `showAdaptiveSheet` and `showNotice` are the shared pieces (ADR 27).
- The map tab leads with a bar split by status; the four counts under it
  each open a list of their parks. That list
  is how a screen reader reaches a park that has not been visited.
- Calendar stays are bars with the park's name, up to three lanes a week.
- Park pages have a bundled NPS photo and description (ADR 26), the stamp
  status picker, and the park's number, visits and days.
- Photos: `tool/fetch_park_photos.dart`, `docs/park-data.md`. The Everglades
  photo came from a park photo contest and is credited as an NPS photo: check
  its terms before a store release.
- Canada: `tool/fetch_ca_park_photos.dart` for the pictures and
  `tool/generate_ca_map.dart` for the outlines. Tuktut Nogait has no picture.
  The credits name the CC licences without a link to them; decide before a
  store release whether the app should list the pictures' pages.

## Known issues

- The calendar always opens at January, far from today late in the year.
- There are 16 calendar colours for 65 parks, so some parks share one.
- Reordering the ranking without a screen reader needs a drag.
- Leaving the Map tab resets its zoom.
- About half the park names do not fit a one-day bar in the calendar; they
  wrap to two lines, then fade.
- Looked at on an iOS 26 simulator in the dark theme on Jan 1 (PR 14), and in
  both themes on Dec 31 (PR 13). Not yet run on Android.
- Native buttons lay out differently from the stand-ins that tests draw: try
  new screens on an iOS 26 simulator before merging (PR 14 found a home
  screen that failed only there).
- Goldens drawn on macOS can differ from CI's Linux ones by a few pixels on
  curves. If `verify` fails on goldens only, take the `*_testImage.png`
  files from its `golden-failures` artifact as the new goldens, after
  looking at them.
- `release.yml` still uploads to Google Play as `com.template.template`;
  it must be `com.apoorvaaditya.wildlog` before the first upload.
- Branch deletion has to be done by hand or with the GitHub setting.

## Apoorva's feedback list (Jan 1)

| # | Item | Status |
|---|------|--------|
| 1 | Percentage next to the number | Done in PR 15 |
| 2 | Four status cards in one row, as a screenshot to judge | Apoorva picked a bar split by status over four counts; done in PR 16 |
| 3 | The title scrolls away | Done in PR 15 |
| 4 | No zoom buttons | Done in PR 15 |
| 5 | Finer outlines for American Samoa and the Virgin Islands | Done in PR 15 |
| 6, 7, 16 | Even gaps, symmetry, full rows | Done in PR 15 (item 7 was cut off at "maybe the") |
| 8 | Share is a button beside settings, no preview | Done in PR 15 |
| 9, 11 | Every visited park is in the ranking; no add, remove or "not ranked yet" | Done in PR 15 |
| 10 | Park photo and description | Done in PR 15 |
| 12 | What else to take from the old spreadsheet | Visit number, visits and days done in PR 15; ideas for the rest are with Apoorva |
| 13 | Liquid glass bottom bar, as screenshots to choose from | Apoorva kept the current bar |
| 14 | Apple look instead of Material | Done in PR 15 |
| 15 | The transitions each platform's users expect | Done in PR 15; replaces item 20 of the Dec 31 list |
| 17 to 20 | Visit form: link label, title size, "Add visit", centred switches | Done in PR 15 |
| 21, 23 | Calendar: names in bars that span the days, no legend | Done in PR 15 |
| 22 | Contour lines stop at the page's edge | Done in PR 15 |
| 24 | App icon P2 | Done in PR 15 |
| 25 | Stamp status picker, smaller | Done in PR 15, size approved; the stamp lands with an animation since PR 16 |

Later on Jan 1, done in PR 16: no "Drag the handle" line on the ranking, and
park descriptions justified, a picture on every milestone
(`MilestoneScenePainter`), and a year switch in the app's own look (ADR 28).
Short calendar names were declined: leave the calendar's names as they are.

## Second feedback list (Jan 1, PR 17)

| # | Item | Status |
|---|------|--------|
| 1 | Calendar: no months before the year's first visit | Done; a year without visits keeps all twelve |
| 2 | No "Not visited" once a visit is logged | Done |
| 3 | A visit sets the status | Done: a park not visited yet becomes "Need to go back" (`VisitedStatusListener`); a chosen status is never changed |
| 4 | Lists of national forests and monuments | F1 and F2 (plain lists) turned down: forests and monuments are to be first-class like parks, with parks still the first thing seen. New options with Apoorva |
| 5 | 16 milestones | Done: lower 48, Alaska and islands, counted from parks visited (`ParkArea`) |
| 6 | Visits on the park page | Picked V2, the trail; done in PR 18 with a "Next time" text per park (ADR 30) |
| 7 | Better limits on the days of a visit | Done: arrive by today, leave up to 60 days later, and Leave moves with Arrive |
| 8, 9 | New look for Your stats and the years | Picked S2 and Y2, done in PR 18 (ADR 29); S2's white page was dropped in PR 20 for P4, stamps straight on the ground |
| 10 | One-time import of the spreadsheet | Done outside the app, straight into the visits store on the phone; nothing of it is in this public repo |
| 11 | Rating | Removed; the ranking says it per park. Old stored visits with a rating still load |
| 12 | Less space between the description and "Read more" | Done |
| 13 | Photo credit by the photo | Was on its faded foot; since PR 19 the last line of the page, as Apoorva did not like it there |
| 14 | The photo's subject hidden by the top bar | Done: since PR 21 the photo itself goes on behind the status bar: half the height of the bar comes from a slightly larger picture, half from drawing out its upper part (`ParkPhotoHeader`), with no blur or shade. The status bar icons go by `photo.darkTop`. It fades into the bar as it scrolls away |
| 15 | Rank on the park page, "Visitation no." instead of "Park no." | Done |

The new designs for forests and monuments are on the local branch
`trial-lands`, kept off main until Apoorva picks.

## Apoorva's feedback list (Dec 31)

The screenshot is `docs/reference/feedback-2026-12-31.png`. Status as of
this handoff:

| # | Item | Status |
|---|------|--------|
| 1 | Remove the globe view | Done in PR 12 |
| 2 | Contour lines as the background of the whole app, not just the map | Done in PR 13 |
| 3 | Bottom bar to switch pages: map, ranking, calendar, following the old HTML views somewhat; keep our design, but separate squares for Alaska, Hawaii, American Samoa and the Virgin Islands | Done in PR 13 and PR 14 |
| 4 | Maps should zoom, some parks are hard to tap | Done in PR 14 |
| 5 | "National Park" under the park name in the national parks' curvy font, overlapping the name a little | Done in PR 14 |
| 6 | Percentage alongside fractions such as 2/64 | Done in PR 12 |
| 7 | Top left: country name with a dropdown icon to pick the country, plus the app name Wildlog | Done in PR 13 |
| 8 | Stats on the map page, under the region maps | Done in PR 13 (under the main map; the region squares don't exist yet) |
| 9 | Settings button top right stays, but its icon is too big for the button | Done in PR 13 |
| 10 | Plus button right of the bottom bar adds visits; the visit form should follow the design page more closely, e.g. the white ticket background | Done in PR 13 and PR 14 |
| 11 | Many buttons don't use the app's font; make it consistent | Done in PR 13 |
| 12 | Remove the option to change themes for now | Done in PR 12 |
| 13 | Doesn't like the "Your status" picker; wants options | Apoorva picked C, the stamps, smaller; done in PR 15 |
| 14 | A park with a visit can't be set to Not visited | Done in PR 12 |
| 15 | Visits UI on the park page will be reworked with Apoorva later | Leave as is |
| 16 | Main number at the top is parks visited, not completed | Done in PR 12 |
| 17 | Four cards below it: completed, mostly complete, need to go back, not visited | Done in PR 12 |
| 18 | Include the new Ocmulgee national park | Done in PR 12 |
| 19 | Wildlog name is very small at the top; make it a reasonable title size | Done in PR 13 |
| 20 | Page transitions: no swipe from the right; expand from the tap (button, pin or card) | Replaced on Jan 1 by standard platform transitions |

Notes on items (from the project's coordinator):

- **3**: keep Wildlog's own design; add separate inset squares for Alaska,
  Hawaii, American Samoa and the Virgin Islands, like the old tracker's
  region cards ("x/y visited"). The Ranking view follows the tracker's
  table with its Rank column and drag to reorder (the tracker stores a
  rank per park; drag rows when sorted by rank). The Calendar follows the
  tracker's calendar: year buttons, 12 month grids (Su to Sa), coloured
  bars per park visit on each day (up to 5, then +N), stable colour per
  park, a legend, tapping a day with one park opens it. Ranking needs a
  new local storage namespace (ADR 6).
- **5**: the curvy font is Yellowtail (Apache 2.0). Bundle the font file in
  `assets/fonts` with its licence, like the other fonts; it is an asset,
  not a package.
- **9**: the icon is too big for the button; make it fit.
- **10**: follow the design page's visit ticket (white ticket background)
  more closely: https://claude.ai/artifact/ByF83eas1tPDRE8dspuf3K
- **15**: leave the park page's visits UI as it is; Apoorva will rework it
  with you later.
- **18**: Ocmulgee Mounds was signed into law Dec 30, 2026, so the count
  is 65. Added to `assets/parks/us.json` (`ocmulgee-mounds`, NPS code
  `ocmu`, Georgia) in PR 12.

## What's left after the feedback

- GPX import (on hold; needs the `gpx` package and a yes).
- PocketBase offline-first sync with optional sign-in (needs the
  `pocketbase` package and a yes).
- Store listings and releases (`docs/releasing.md`, `docs/store/`).

## Next step

Milestones are off the home page until Apoorva picks new pictures for them, in
the look of mail stamps. Their rules (`Milestone.all`) and names in the ARB
files stay; the round patches were removed in PR 20.

Build forests and monuments the way Apoorva picks (item 4 of the second list),
then drop the trial branch.
