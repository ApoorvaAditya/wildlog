# 2. Make invalid states unrepresentable

Status: accepted

## Context

Bad data, stale configuration and impossible UI states are the usual cause of crashes. Runtime checks scattered through the code are easy to forget.

## Decision

Types are shaped so a wrong value cannot be built: value objects with a private constructor and a `create` that returns `Either` (`CounterValue`, `HttpUrl`, `AuthEmail`), closed enums, sealed unions for states and failures, `NonEmptyList` for "at least one", typestate constructors for things that need setup. `test/architecture/invalid_states_test.dart` scans the source for public constructors or `copyWith` on validated types.

## Consequences

Adding a variant to a sealed type breaks every `switch` over it until handled; that is intended. Tests build values through `create`, never a back door.
