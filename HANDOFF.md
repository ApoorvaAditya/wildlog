# Wildlog handoff (Dec 31, 2026)

This file lets a fresh Claude Code session take over Wildlog cold. It is on
branch `wildlog-feedback-2`, which holds work in progress (see "Half done").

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

Read `README.md`, `docs/architecture.md` and `docs/adr/` (ADRs 1 to 21;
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

## Built and merged (main = 9cb7ab8)

| PR | What |
|----|------|
| 5 | Scaffold: home map and counts, park list, park page with status, 64-park data file, design tokens and fonts, CI fixes |
| 6 | Visit log (add, edit, delete visits with all the fields above) |
| 7 | Countries as data, US only |
| 8 | Night globe (since removed in PR 12) |
| 9 | Stats: totals, milestones, each year (ADR 21) |
| 10 | CI: libcurl for the Linux build |
| 11 | Share a picture of the map (stats screen) |

Main built green on every platform after PR 11.

## Open branches and PRs

- **PR 12, `wildlog-feedback-1`** (open, not merged, checks were still
  running at handoff): drops the globe, adds Ocmulgee Mounds (65 parks),
  headline is parks visited with a percentage, four status cards, theme
  switch removed, Not visited blocked when a park has a visit. Feedback
  items 1, 6, 12, 14, 16, 17, 18. Locally: analyze clean, 487 tests pass,
  100% coverage. Next: when green, rebase onto main if behind,
  squash-merge, delete the branch.
- **`wildlog-feedback-2`** (this branch, no PR, stacked on
  `wildlog-feedback-1`): work in progress, see below.
- Dependabot PRs 1 to 4 (Gradle, Kotlin, Android plugin, GitHub Actions)
  are open and untouched.

## Half done on `wildlog-feedback-2`

Committed as work in progress. `flutter analyze lib` is clean, but the
TESTS HAVE NOT BEEN UPDATED and will fail. What is in it:

- `lib/design_system/contour_backdrop.dart`: `ContourBackdrop` and the
  `ContourPainter` (moved out of `park_map.dart`). Every page's Scaffold is
  wrapped in it, the MaterialApp builder too, and the theme's scaffold and
  app bar backgrounds are now transparent (item 2).
- `lib/design_system/field_tab_bar.dart`: `FieldTabBar`, a rounded bar of
  tabs with the add button to its right (items 3 and 10, entry point).
- `lib/features/parks/presentation/widgets/main_scaffold.dart`:
  `MainScaffold` with a header (country pop-up button above a large
  "Wildlog" title in Zilla Slab, settings button on the right) and the tab
  bar. Tabs are Map and Ranking for now; Calendar is still to add
  (`MainTab` enum). The add button opens `park_picker.dart` (a sheet with a
  search field) and then the new-visit form (items 7, 19, 10).
- `HomeView` now takes `share:` and shows counts, the map (or the list for
  a country with no map) and `StatsSection` under it (item 8). The old
  map/list switch and the stats screen and route are gone.
  `lib/features/stats/presentation/pages/stats_view.dart` became
  `widgets/stats_section.dart`.
- `RankingView` at `/ranking`: for now just the park list. Tab routes use
  `NoTransitionPage`.
- Apple buttons: `AdaptiveIconButton` draws SF Symbols at 17 pt instead of
  24 (item 9). Native buttons and the segmented control use Overpass
  (`labelFontFamily`), and the theme's `cupertinoOverrideTheme` sets
  Overpass for Cupertino menus and pickers (item 11). None of this has been
  seen on a device.
- ARB: added `tabMap`, `tabRanking`, `parkPickerTitle`, `parkPickerSearch`,
  `parkPickerEmpty`, `statsSection`; removed `homeView*`, `statsOpenTooltip`,
  `statsTitle`, `statsParksVisited`, `statsParksCompleted`. l10n and pseudo
  localizations regenerated.

To finish this branch:

1. Update tests: `test/features/stats/presentation/stats_view_test.dart`
   (now `StatsSection`), `home_view_test.dart` (`HomeView(share: ...)`, no
   map/list switch, stats under the map), `test/app/app_router_test.dart`
   (stats route test goes; add tab and add-button tests),
   `test/l10n/pseudo_localization_test.dart` (the `stats` entry), new tests
   for `FieldTabBar`, `MainScaffold`, `ParkPicker`, `ContourBackdrop`,
   `RankingView`, the e2e flow in `integration_test/`.
2. Regenerate goldens, get coverage back to 100%.
3. Rebase onto main once PR 12 is merged, open the PR, merge on green.

## Known issues

- Never run on a real device or simulator. Everything is checked by tests
  and CI builds only.
- The globe needed iOS 17 and macOS 14; PR 12 removes it and puts the
  deployment targets back to iOS 15 and macOS 12. Until PR 12 merges, main
  still needs iOS 17.
- Branch deletion has to be done by hand or with the GitHub setting.

## Apoorva's feedback list (Dec 31)

The screenshot is `docs/reference/feedback-2026-12-31.png`. Status as of
this handoff:

| # | Item | Status |
|---|------|--------|
| 1 | Remove the globe view | Done in PR 12 (not merged) |
| 2 | Contour lines as the background of the whole app, not just the map | Partly: built on `wildlog-feedback-2`, tests to update |
| 3 | Bottom bar to switch pages: map, ranking, calendar, following the old HTML views somewhat; keep our design, but separate squares for Alaska, Hawaii, American Samoa and the Virgin Islands | Partly: bar with Map and Ranking on `wildlog-feedback-2`; Calendar, real ranking and the inset squares not started |
| 4 | Maps should zoom, some parks are hard to tap | Not started |
| 5 | "National Park" under the park name in the national parks' curvy font, overlapping the name a little | Not started |
| 6 | Percentage alongside fractions such as 2/64 | Done in PR 12 |
| 7 | Top left: country name with a dropdown icon to pick the country, plus the app name Wildlog | Partly: on `wildlog-feedback-2` |
| 8 | Stats on the map page, under the region maps | Partly: on `wildlog-feedback-2` (under the main map; the region squares don't exist yet) |
| 9 | Settings button top right stays, but its icon is too big for the button | Partly: 17 pt symbol on `wildlog-feedback-2`, unchecked on device |
| 10 | Plus button right of the bottom bar adds visits; the visit form should follow the design page more closely, e.g. the white ticket background | Partly: button and park picker on `wildlog-feedback-2`; ticket form not started |
| 11 | Many buttons don't use the app's font; make it consistent | Partly: on `wildlog-feedback-2`, unchecked on device |
| 12 | Remove the option to change themes for now | Done in PR 12 |
| 13 | Doesn't like the "Your status" picker; wants options | Not started (options only, see notes) |
| 14 | A park with a visit can't be set to Not visited | Done in PR 12 |
| 15 | Visits UI on the park page will be reworked with Apoorva later | Leave as is |
| 16 | Main number at the top is parks visited, not completed | Done in PR 12 |
| 17 | Four cards below it: completed, mostly complete, need to go back, not visited | Done in PR 12 |
| 18 | Include the new Ocmulgee national park | Done in PR 12 |
| 19 | Wildlog name is very small at the top; make it a reasonable title size | Partly: on `wildlog-feedback-2` |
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
- **5**: the curvy font is Yellowtail (OFL). Bundle the font file in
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

1. Check PR 12's CI. When green: rebase onto main if behind, squash-merge,
   delete `wildlog-feedback-1`.
2. Finish `wildlog-feedback-2` (tests, goldens, coverage), rebase onto main,
   open its PR, merge on green.
3. Then, in order: map inset squares and zoom (3, 4); Ranking with drag to
   reorder (3); Calendar (3); Yellowtail "National Park", ticket visit form,
   expand-from-tap transitions (5, 10, 20); status picker options for
   Apoorva to choose from (13).
