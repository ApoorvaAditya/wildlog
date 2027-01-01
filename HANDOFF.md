# Wildlog handoff (Jan 1, 2027)

This file lets a fresh Claude Code session take over Wildlog cold.

## Goal

Wildlog is Apoorva's national parks visit logger: for their own use first,
published to the App Store and Play Store later. It was built from their
Flutter DDD template (`flutter_app_template`). Platforms: iPhone, Android
and web (desktop builds exist because the template has them).

## Requirements (stated by Apoorva, Dec 29)

- Organised by country. US only for now, but countries are data, not code
  (ADR 19). The park list comes from a data file (`assets/parks/us.json`,
  `docs/park-data.md`).
- Four statuses the user sets: completed, mostly complete, need to go back,
  not visited.
- Visit log per park: dates, notes, rating, companions, activities (any,
  any time, each can hold an AllTrails link), photos (camera roll refs or a
  Google Photos album link), where they stayed, passport stamp, magnet.
- AllTrails GPX import, stats only.
- Park pages: NPS photo and description, plus the visits. No closures.
- Stats: milestones, year in review, totals, a shareable map image.
- Home is the map with counts.
- Log only for now; start fresh, no import from the old tracker.
- Same backend setup as Quotability: PocketBase, offline first, own sync,
  latest edit wins, optional sign-in.

## Decisions

- App ID: `com.apoorvaaditya.wildlog` (dev flavor `.development`). Apoorva
  said keep it.
- US only, countries as data (ADR 19). Map outlines are code, park list is
  data (ADR 18).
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
- NPS photo and description need Apoorva's free NPS API key. Asked Dec 30,
  no answer yet.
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

Read `README.md`, `docs/architecture.md` and `docs/adr/` (ADRs 1 to 24;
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
  `ZoomableParkMap` zooms 1x to 8x by pinch, double tap or buttons.
- `lib/features/ranking` stores one ordered list per country (ADR 22).
- `lib/features/calendar` is worked out from the visits and stores nothing.
  A park's colour comes from its id (`lib/theme/park_colors.dart`).
- The visit form is a permit with its own theme, `AppTheme.ticket`; its
  controls are drawn by Flutter (ADR 24).
- `ParkSignName` sets the official designation in Yellowtail (Apache 2.0).
  Parks that are not plainly "National Park" say so in `us.json`.

## Known issues

- The calendar always opens at January, far from today late in the year.
- There are 16 calendar colours for 65 parks, so some parks share one.
- Reordering the ranking without a screen reader needs a drag.
- Leaving the Map tab resets its zoom.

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
| 13 | Doesn't like the "Your status" picker; wants options | Three options drawn, waiting for Apoorva to pick: A status row with a sheet (recommended), B trail, C stamp album |
| 14 | A park with a visit can't be set to Not visited | Done in PR 12 |
| 15 | Visits UI on the park page will be reworked with Apoorva later | Leave as is |
| 16 | Main number at the top is parks visited, not completed | Done in PR 12 |
| 17 | Four cards below it: completed, mostly complete, need to go back, not visited | Done in PR 12 |
| 18 | Include the new Ocmulgee national park | Done in PR 12 |
| 19 | Wildlog name is very small at the top; make it a reasonable title size | Done in PR 13 |
| 20 | Page transitions: no swipe from the right; expand from the tap (button, pin or card) | Not started |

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
- **13**: do NOT build a new picker yet. Bring Apoorva 2 or 3 options, each
  with how it would work and look, with mockup pictures if possible, and
  let them pick.
- **15**: leave the park page's visits UI as it is; Apoorva will rework it
  with you later.
- **18**: Ocmulgee Mounds was signed into law Dec 30, 2026, so the count
  is 65. Added to `assets/parks/us.json` (`ocmulgee-mounds`, NPS code
  `ocmu`, Georgia) in PR 12.

## What's left after the feedback

- NPS photo and description on park pages (needs Apoorva's NPS API key).
- GPX import (on hold; needs the `gpx` package and a yes).
- PocketBase offline-first sync with optional sign-in (needs the
  `pocketbase` package and a yes).
- Store listings and releases (`docs/releasing.md`, `docs/store/`).

## Next step

In order: expand-from-tap transitions (20); the status picker once Apoorva
has picked an option (13).
