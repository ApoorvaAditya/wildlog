# 8. Bloc for state, hooks for widget lifecycle

Status: accepted

## Context

State changes need to be explicit and testable; widget-owned controllers are a classic leak when disposed by hand.

## Decision

Blocs register one handler over a sealed event and switch exhaustively; states are sealed unions with an error state that offers a way out. Widgets that need state or controllers are `HookWidget`s (`flutter_hooks`): `useState`, `useEffect`, `useAnimationController`, ... A scan rejects `StatefulWidget` and hand-made controllers. Widget tests run with leak tracking on.

## Consequences

Contributors must know hooks. Leaks are caught by the test suite instead of in review.
