# 14. Time, ids and randomness are interfaces

Status: accepted

## Context

Code that reads the wall clock or a global random generator cannot be tested deterministically.

## Decision

`Clock`, `IdGenerator` (random UUID v4 as a validated `UniqueId`) and `RandomSource` live in app_core; the app registers the system implementations; tests use `FakeClock`, `SequentialIdGenerator` and `FixedRandomSource`. A scan rejects `DateTime.now` and `Random(...)` outside the one implementation of each.

## Consequences

Constructors take one more parameter; tests no longer sleep or race.
