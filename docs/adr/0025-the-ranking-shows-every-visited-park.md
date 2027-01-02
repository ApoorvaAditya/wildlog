# 25. The ranking shows every visited park

Status: accepted.

## Context

The user had to add parks to their ranking one by one, with a second list of
the parks not ranked yet below it. They asked for neither: every park they
have been to belongs in the ranking, to be put in order.

## Decision

- A park is visited when its status says so, or a visit to it is logged.
  Logging a visit does not set the status, so either is enough.
- Shown are the stored order (ADR 22) filtered to the visited parks, then the
  visited parks it does not hold, by the day of their first logged visit, then
  by name. Parks with a visited status and no logged visit have no day and
  come last, by name.
- The list is worked out, never stored (as in ADR 21), so nothing has to be
  written when a park becomes visited.
- Dragging saves the whole order that was on screen, so the change carries it.
- A park that stops being visited is hidden and keeps its stored place: a
  status changed by mistake loses nothing. The parks on screen swap only the
  places they hold together.
- The order is locked until the user opens the lock beside the heading, as a
  row is easily dragged by mistake. Nothing is stored: coming back to the tab
  finds it locked.
- There is no adding or removing. Rankings stored before this hold parks the
  user has not visited; they are read as they are and not shown.

## Consequences

- A park the user never dragged can change place when an earlier visit to it
  or to another park is logged. The first drag fixes the places of all parks
  on screen.
- A park cannot be left out of the ranking while it is visited.
- The ranking needs the visits, so it waits for them to load. If they cannot
  be read, it shows the parks with a visited status and says so.
