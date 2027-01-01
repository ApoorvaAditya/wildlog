# 29. Photo stamps say the description, and the park page the credit

Status: accepted, changed in PR 20. Narrows the rule of ADR 26 that a picture
is never shown without its credit and its description, for the small stamps of
the years.

## Context

The years on the home screen show new parks as postage stamps with their
photos. A stamp is a few dozen points across: a credit cannot be read on it,
and one under each stamp would crowd out the pictures. At first an opened year
listed its credits in one line; Apoorva had it removed, as the park page has
them already.

## Decision

- A stamp's semantics label is the park's name and what its photo shows.
- The credit is the last line of the park's page, which the stamp opens.
- A park without a photo, or whose file cannot be read, gets a drawn picture
  in the same frame, and only its name is said.

## Consequences

- Anywhere else that shows a park's photo small needs the same two things:
  the description for screen readers, and a way to the page with the credit.
