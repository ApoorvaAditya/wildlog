# 28. A segmented choice is drawn in the app's look

Status: accepted. Refines [record 10](0010-an-adaptive-design-system-native-apple-look.md) and [record 16](0016-menus-alerts-and-wheels-are-flutters-own.md).

## Context

The years on the calendar were a native segmented control: grey glass between a spruce header and spruce cards. Apoorva asked for it to follow the rest of the design, and had already kept the app's own tab bar over a glass one.

## Decision

`FieldSegmentedControl` replaces `AdaptiveSegmentedControl` on every platform. It is drawn by Flutter like `FieldTabBar`: a panel with the outline of the cards, and the chosen part raised. It takes values of any type, each part is at least 48 high, and it reads as a group of exclusive buttons.

## Consequences

It does not pick up Apple's glass or its settings. Buttons stay native.
