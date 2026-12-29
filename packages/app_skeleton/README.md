# app_skeleton

Skeleton (shimmer) loading placeholders in the shape of the content that is
loading.

Optional: the app does not depend on this package until you opt in. It is
pure widgets (no DI module, nothing to register) with 100% test coverage
enforced by `tool/check_packages.dart`.

## Use

Add the dependency to the app's `pubspec.yaml`:

```yaml
dependencies:
  app_skeleton:
    path: packages/app_skeleton
```

Build the placeholder from `SkeletonBone`s in the same layout as the real
content, wrap it in a `Skeleton`, and show it in the loading state:

```dart
final label = SkeletonLabel.create(context.l10n.loadingSemanticLabel)
    .getOrElse((_) => throw StateError('blank label'));  // or handle the Left

PostsLoading() => Skeleton(
  label: label,
  child: const Column(children: [SkeletonBone.line(widthFactor: .6), ...]),
),
// or, for a list of rows:
PostsLoading() => SkeletonList(label: label),
```

## Guarantees

- **Accessible:** one semantics node with the (localized) `SkeletonLabel`;
  the bones are hidden from screen readers. A skeleton cannot be silent: the
  label is required and validated (non-blank, at most 100 characters).
- **Reduced motion:** with `MediaQuery.disableAnimations` the bones stay
  still and no animation runs; toggling the setting takes effect live.
- **Themed:** colours come from the colour scheme (light, dark,
  high-contrast), nothing hard-coded. The sweep mirrors in right-to-left.
- **Sizes are checked:** bone dimensions must be positive and finite, a line's
  width is a fraction in (0, 1]; a `const` bone with a bad size does not
  compile, a computed one asserts in debug builds.
- A bone outside a `Skeleton` is still a valid, static shape.

Avoid `pumpAndSettle` in tests while a skeleton is shown: the shimmer repeats
forever. Pump a fixed duration, or enable reduced motion in the test.
