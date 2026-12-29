# app_responsive

Layout for phones, foldables, tablets and resizable windows, following the
[Material 3 window size classes](https://m3.material.io/foundations/layout/applying-layout/window-size-classes).

Optional: the app does not depend on this package until you opt in (the
reference screens use `ConstrainedContent`, so the template app does). Pure
widgets, no DI. 100% test coverage is enforced by `tool/check_packages.dart`.

## Use

Add `app_responsive: {path: packages/app_responsive}` to the app's
`pubspec.yaml`, then:

- **`ConstrainedContent(child: ...)`**: reading-width column (720 by default,
  at least 320, never unbounded), centred. Wrap list and form bodies so they do
  not stretch edge to edge on a tablet or desktop window.
- **`ResponsiveLayout(compact: ..., expanded: ...)`**: picks a layout by width.
  `compact` is **required**, so no size lacks a layout; a missing larger layout
  falls back to the nearest smaller one.
- **`ResponsiveBuilder`** / **`WindowClass`**: width classes `compact` (<600),
  `medium` (600-839), `expanded` (840-1199), `large` (1200-1599), `extraLarge`
  (1600+) and height classes `compact` (<480), `medium`, `expanded` (900+).
  Measured on the space the widget is *given*, not the screen, so split-screen,
  free-form windows and nested panes are classified correctly.
- **`AdaptiveTwoPane(first:, second:, single:)`**: list and detail side by
  side when there is room (from 600, 40/60 by default), `single` when there is
  not, and split around a vertical **hinge or half-opened fold** of a foldable
  so nothing sits in the crease. Place it where it fills the window width.
- **`AdaptiveNavigation`**: bottom bar (compact), rail with labels (medium),
  extended rail (expanded and up). `NavDestinations` needs 2 to 6 distinct,
  non-blank labels; a stale selected index is clamped.

## Checklist for "works on every device"

Most of this is Flutter's default behaviour; verify it for your screens:

- Scrollable bodies (no fixed heights) and `SafeArea` (notches, cut-outs).
- Text at 2x scale and long translations: use `Flexible`/`Expanded`, avoid
  fixed-width labels.
- Landscape phones (height compact): avoid layouts that need tall space.
- Run the app in a resizable desktop window and on a foldable emulator
  (Android Studio's "Pixel Fold") and check both postures.
- Prefer testing at several sizes: `tester.view.physicalSize = Size(w, h)`.
