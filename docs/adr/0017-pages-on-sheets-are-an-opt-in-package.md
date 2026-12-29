# 17. Pages on sheets are an opt-in package

Status: accepted

## Context

Some apps are about one thing that stays in view, such as a chart, a picture or a video, with pages on a sheet over it. Flutter's modal bottom sheet covers what is behind it, and a drag on a list in it can move both. Most apps do not need more than that.

## Decision

`app_sheets` is an opt-in package with its own page and route types. It builds on `liquid_glass_widgets` (MIT) for the motion of the sheet and decides itself whether a drag belongs to a list or to the sheet. The sheets are opaque. On wide windows they are panels at the side. A swipe never closes a sheet: it would take along what the user typed.

## Consequences

Apps that do not opt in get neither the code nor the dependency. Every page on a sheet needs a close button. The package reaches into how `liquid_glass_widgets` shares a drag with lists, so its tests on drags have to pass before that dependency is updated.
