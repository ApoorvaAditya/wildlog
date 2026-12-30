# app_share

Shares text, links and PNG pictures through the system share sheet, over
[`share_plus`](https://pub.dev/packages/share_plus).

Optional: the app does not depend on this package until you opt in. 100% test
coverage is enforced by `tool/check_packages.dart`.

## Opt in

1. Add `app_share: {path: packages/app_share}` to the app's `pubspec.yaml`.
2. List the module in `lib/di/injection.dart`:
   `externalPackageModulesBefore: [ExternalModule(AppSharePackageModule)]`
3. `fvm dart run build_runner build --workspace` (stop the watcher first).

## Use

```dart
Builder(
  builder: (context) => AdaptiveIconButton(
    label: context.l10n.shareLabel,
    icon: AppIcons.share, // add it to AppIcons
    onPressed: () async {
      final content = ShareText.create('Look at this').getOrElse(...);
      await getIt<ShareService>().shareText(content, ShareAnchor.of(context));
    },
  ),
)
```

## What it gives you

- `ShareService.shareText(ShareText, ShareAnchor)`, `shareLink(ShareLink,
  ShareAnchor)` and `shareImage(ShareImage, ShareAnchor)`, returning `Either<ShareFailure, ShareOutcome>`; never throws.
  `ShareOutcome` is `shared`, `dismissed` or `unknown` (the platform does not
  report what the user did).
- **No blank shares:** `ShareText` is trimmed, 1 to 10000 characters, with an
  optional 200-character subject. `ShareLink` takes an `HttpUrl`.
  `ShareImage` takes bytes that start with the PNG signature and a plain
  `.png` file name, with optional `ShareText` beside it.
- **The iPad anchor cannot be forgotten:** every call requires a
  `ShareAnchor`, always a finite, non-empty rectangle. `ShareAnchor.of(context)`
  uses the widget's own box (pass the share button's context), and falls back to
  the screen centre if the box is not laid out yet.
