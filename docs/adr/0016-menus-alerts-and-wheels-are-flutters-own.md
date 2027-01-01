# 16. Menus, alerts and wheels are Flutter's own

Status: accepted. Refines [record 10](0010-an-adaptive-design-system-native-apple-look.md).

## Context

Not every control gains from being a native view. Buttons and segmented controls do: only Apple's glass follows the settings of the system. What comes up for a moment and goes away again is different. It has to fit in with Flutter's pages, dialogs and sheets while those move, and native views have trouble there: with versions of `cupertino_native_better` before 2.26, UIKit's inline calendar could freeze the app while its popup closed.

## Decision

On Apple platforms, `pickDate` shows the wheels of `CupertinoDatePicker`, `AdaptivePopUpButton` a `CupertinoMenuAnchor`, and `confirmDestructiveAction` and `showNotice` a `CupertinoAlertDialog`. They come from `cupertino_ui`, which Flutter maintains. `AppIcon` carries a Cupertino glyph for them.

## Consequences

The close button of a sheet is a `GlyphButton`, drawn by Flutter, for the same reason.

They use the language of the app, each option of a menu can have a language of its own for screen readers, and widget tests can tap them. They do not get Liquid Glass until `cupertino_ui` has it. Screens do not notice which of the two they get, so `CNPopUpButton` or `CNDatePicker` can take over in one place.
