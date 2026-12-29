# app_sheets

Pages on sheets that come up from the bottom, like those of Apple's own apps: over
a chart, a picture or a video, which stays in use next to them.

Optional: the app does not depend on this package until you opt in. It is
pure widgets (no DI module, nothing to register) with 100% test coverage
enforced by `tool/check_packages.dart`. For a simple sheet with a few choices,
use Flutter's `showModalBottomSheet` instead.

It draws with [`liquid_glass_widgets`](https://pub.dev/packages/liquid_glass_widgets)
(MIT). The sheets themselves are opaque, in the colours of the theme: people
read on them.

## Use

Add the dependency to the app's `pubspec.yaml`:

```yaml
dependencies:
  app_sheets:
    path: packages/app_sheets
```

Put the sheets in a navigator of their own, above what they are about, and
share their height with `SheetHeights`. With `go_router` that is a `ShellRoute`:

```dart
Stack(
  children: [
    const Positioned.fill(child: ChartView()),
    SheetHeights(child: navigator),
  ],
)
```

A route gives a `SheetPage`:

```dart
@override
Page<void> buildPage(BuildContext context, GoRouterState state) => SheetPage(
  key: state.pageKey,
  kind: SheetKind.resizable(texts), // or const SheetKind.page()
  child: const DetailPage(),
);
```

| Kind | For | Behaviour |
|------|-----|-----------|
| `SheetKind.resizable` | What the sheet says is about what is behind it | Rests at three heights. What is behind stays in use. |
| `SheetKind.page` | Settings, forms, search | Covers and dims the rest |

`showSheet` asks a question on a `page` sheet and returns the answer.

- `SheetTitleBar` is the name of the page with your close button. **Every page
  needs one:** a swipe or a tap next to the sheet does not close it, so nobody
  loses what they typed. Back gestures of the platform and Escape do.
- `FitsSheet` around a page makes the sheet no higher than its content. Lists
  in it need `shrinkWrap: true`, so use it for short pages.
- `KeepsDrags` around a wheel or a slider keeps its drags from the
  sheet.
- `const SheetHeightRequest(SheetHeight.half).dispatch(context)` moves the
  sheet from inside.
- `SheetTexts.create` takes the localized words for screen readers.

## Guarantees

- **Accessible:** screen readers and the arrow keys change the height; only the
  sheet on top can be reached.
- **Wide windows** and phones on their side get a panel at the start side
  instead, `AppSheet.asideWidth` wide. Leave that much room beside your content.
- **Drags** on a list scroll it. Once it has been scrolled, the same drag never
  moves the sheet too.
- **State is kept:** a sheet that is covered stays built, out of sight. A new
  one opens as high as the one below, which comes back no higher than what
  covered it.
- **Reduced motion:** sheets fade in instead of sliding.

## Good to know

- `go_router` leaves pages opened with `push` out of the address bar on web.
  Set `GoRouter.optionURLReflectsImperativeAPIs = true` or open them with `go`.
- On web, a platform view behind the sheets (an embedded page, a video) takes
  their taps. Wrap your pages in `PointerInterceptor` (`pointer_interceptor`).
- `liquid_glass_widgets` keeps one placeholder `Image` in a static field.
  With leak tracking on, ignore `'Image'` in `test/flutter_test_config.dart`
  as this package does.
