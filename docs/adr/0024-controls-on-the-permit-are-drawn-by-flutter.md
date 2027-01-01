# 24. Controls on the permit are drawn by Flutter

Status: accepted. An exception to ADR 10.

## Context

The visit form is a trail permit: light paper with dark ink, on the dark
ground of the dark theme too. ADR 10 asks for Apple's own controls on iOS and
macOS. Those are native views that follow the brightness of the whole app, not
of the part of the screen they are on, so in the dark theme they would be
drawn for a dark ground on top of light paper.

## Decision

- Inside the permit, the dates, the add and remove buttons and the two
  switches are drawn by Flutter and take their colours from
  `AppTheme.ticket`.
- Save and Delete stand below the permit, on the app's own ground, and stay
  native. So does the date wheel, which opens in its own sheet.

## Consequences

- The form looks the same on every platform, and golden tests can show it.
- These controls do not get changes to Apple's design on their own.
- New controls on the permit follow this record; everywhere else ADR 10 holds.
