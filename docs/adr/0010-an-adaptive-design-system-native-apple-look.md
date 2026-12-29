# 10. An adaptive design system: native Apple look

Status: accepted

## Context

iOS and macOS apps should feel native, including Liquid Glass.

## Decision

Screens never import `cupertino_native_better`; they use `Adaptive*` widgets that switch exhaustively over `UiStyle` (`material` or `apple`). Material is used everywhere else and always on web. Goldens render the Material branch; widget tests select a branch with `ThemeData(platform:)`.

## Consequences

Each new native control needs an adaptive wrapper with a Material counterpart and tests for both.
