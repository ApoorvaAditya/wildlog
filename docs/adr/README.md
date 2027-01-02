# Architecture decision records

Short records of the decisions this template is built on: what the situation was, what was decided, and what follows. They describe the code as it is; when a decision changes, add a new record that supersedes the old one instead of rewriting history.

| # | Decision |
|---|----------|
| 1 | [Clean architecture with DDD layers](0001-clean-architecture-with-ddd-layers.md) |
| 2 | [Make invalid states unrepresentable](0002-make-invalid-states-unrepresentable.md) |
| 3 | [Errors are values: Either, Option and Unit](0003-errors-are-values-either-option-and-unit.md) |
| 4 | [Interfaces everywhere, wired with injectable](0004-interfaces-everywhere-wired-with-injectable.md) |
| 5 | [A pub workspace of opt-in packages](0005-a-pub-workspace-of-opt-in-packages.md) |
| 6 | [Local storage: namespaced key-value stores with versioned data](0006-local-storage-namespaced-key-value-stores-with-versioned-data.md) |
| 7 | [Offline reads fall back to the last good copy](0007-offline-reads-fall-back-to-the-last-good-copy.md) |
| 8 | [Bloc for state, hooks for widget lifecycle](0008-bloc-for-state-hooks-for-widget-lifecycle.md) |
| 9 | [Typed routes, with an auth gate decided by a pure policy](0009-typed-routes-with-an-auth-gate-decided-by-a-pure-policy.md) |
| 10 | [An adaptive design system: native Apple look](0010-an-adaptive-design-system-native-apple-look.md) |
| 11 | [The tooling enforces the rules](0011-the-tooling-enforces-the-rules.md) |
| 12 | [Logs are scrubbed before they are reported, and gated per environment](0012-logs-are-scrubbed-before-they-are-reported-and-gated-per-environment.md) |
| 13 | [One shared refresh when the server answers 401](0013-one-shared-refresh-when-the-server-answers-401.md) |
| 14 | [Time, ids and randomness are interfaces](0014-time-ids-and-randomness-are-interfaces.md) |
| 15 | [Desktop updates from a static HTTPS feed](0015-desktop-updates-from-a-static-https-feed.md) |
| 16 | [Menus, alerts and wheels are Flutter's own](0016-menus-alerts-and-wheels-are-flutters-own.md) |
| 17 | [Pages on sheets are an opt-in package](0017-pages-on-sheets-are-an-opt-in-package.md) |
| 18 | [The park list is data, map outlines are code](0018-park-list-is-data-map-outlines-are-code.md) |
| 19 | [Countries are data](0019-countries-are-data.md) |
| 20 | [A globe from Visado](0020-a-globe-from-visado.md) (superseded) |
| 21 | [Stats are worked out, never stored](0021-stats-are-worked-out.md) |
| 22 | [A ranking is one ordered list per country](0022-a-ranking-is-one-ordered-list-per-country.md) |
| 23 | [Flat maps have insets and zoom](0023-flat-maps-have-insets-and-zoom.md) |
| 24 | [Controls on the permit are drawn by Flutter](0024-controls-on-the-permit-are-drawn-by-flutter.md) |
| 25 | [The ranking shows every visited park](0025-the-ranking-shows-every-visited-park.md) |
| 26 | [Park photos and descriptions are bundled](0026-park-photos-and-descriptions-are-bundled.md) |
| 27 | [Sheets, notices and tabs behave like the platform](0027-sheets-notices-and-tabs-behave-like-the-platform.md) |
| 28 | [A segmented choice is drawn in the app's look](0028-a-segmented-choice-is-drawn-in-the-apps-look.md) |
| 29 | [Photo stamps say the description, and the park page the credit](0029-photo-stamps-say-the-description.md) |
| 30 | [A park plan is one text per park](0030-a-park-plan-is-one-text-per-park.md) |
| 31 | [Canada has reserves, a map and pictures from Commons](0031-canada-has-reserves-and-pictures-from-commons.md) |

## Adding one

Copy the shape of any record (title, status, context, decision, consequences), number it next, and add it to the table above.
