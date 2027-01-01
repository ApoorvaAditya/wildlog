# 30. A park plan is one text per park

Status: accepted

## Context

A park's page should hold what the user still wants to do there, whether they have been or not. It belongs to the park, not to a visit, and sync is to come, which keeps the latest edit.

## Decision

- A plan is one free text per park, with the rules and length limit of the notes of a visit (`VisitNotes`), and an `updatedAt`. Emptying the text removes the plan.
- It is a feature of its own, `plans`, shaped like the ranking.
- All plans are one JSON value under the key `plans` in the `park_plans` store (ADR 6), in the `user` scope: `{"plans": {"<park id>": {"text": "...", "updatedAt": "..."}}}`, with the time in UTC. A change of shape appends a migration to the namespace.
- An invalid entry is left out on screen and stays on disk when another park's plan is saved.
- A change that cannot be saved is taken back and reported. A value that is not understood at all is replaced by the next change; a store that cannot be read is never written.

## Consequences

- Sync can merge park by park: the later `updatedAt` wins.
- A removed plan leaves no trace, so sync will need a record of removals, or another device's older text comes back.
