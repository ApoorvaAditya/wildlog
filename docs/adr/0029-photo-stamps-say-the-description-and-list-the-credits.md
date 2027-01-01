# 29. Photo stamps say the description and list the credits by the year

Status: accepted. Narrows the rule of ADR 26 that a picture is never shown
without its credit and its description, for the small stamps of the years.

## Context

The years on the home screen show new parks as postage stamps with their
photos. A stamp is a few dozen points across: a credit cannot be read on it,
and one under each stamp would crowd out the pictures.

## Decision

- A stamp's semantics label is the park's name and what its photo shows.
- The credits of a year's photos are one "Photos:" line under its stamps,
  each photographer once. It is shown wherever all of a year's new parks are:
  in an opened year, and in a year with too few to need opening.
- A folded year shows four stamps without the line; opening it shows the
  credits.
- A park without a photo, or whose file cannot be read, gets a drawn picture
  in the same frame, and only its name is said.

## Consequences

- The park page still shows its photo's credit, as the last line of the page
  (ADR 26).
- Anywhere else that shows a park's photo small needs the same two things:
  the description for screen readers and the credit within reach.
