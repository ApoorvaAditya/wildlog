# 27. Sheets, notices and tabs behave like the platform

Status: accepted. Refines [record 10](0010-an-adaptive-design-system-native-apple-look.md) and [record 16](0016-menus-alerts-and-wheels-are-flutters-own.md).

## Context

On iPhone the app still showed Material: snack bars, list tiles, radio rows, an outlined search field. Each sheet had its own title and gaps, and sheets opened inside the tabs' navigator. Tabs used a page without transitions, so on iOS a tab stood still while a park page slid over it.

## Decision

- Every sheet comes from `showAdaptiveSheet`: a grabber, a title, a round close button and the same side gaps, closed by the button, a swipe down or a tap beside it. It goes on the root navigator, above the tab bar and where native buttons notice it. It is Flutter's modal bottom sheet on every platform, shaped per platform. `CupertinoSheetRoute` is not used: a tap beside it does not close it, and it has no short form.
- `showNotice` is how the app says that something failed. On Apple platforms it is an alert with OK, elsewhere a snack bar. A newer notice takes the place of the one showing; nothing stacks.
- Pages use Flutter's transitions for each platform. A new visit is a full screen dialog. Tabs are a `TabPage`: they replace each other at once, and move like any page when another one comes over them. Android opts in to predictive back.
- Reduced motion is left to Flutter. It shortens animations where the system asks for animations to be removed (Android). iOS keeps its slide under Reduce Motion, as its own apps do.

## Consequences

A new sheet or failure message needs no styling of its own. Notices look different on the two styles, so tests of them pick a platform. `test/app/navigation_test.dart` pins down how pages move.
