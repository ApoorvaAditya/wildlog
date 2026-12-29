# 3. Errors are values: Either, Option and Unit

Status: accepted

## Context

Exceptions are invisible in signatures, so a missing `catch` is a crash that no tool reports.

## Decision

Anything that can fail returns `Either<Failure, T>` (fpdart); absence is `Option<T>`; "no value" is `Unit`, never `void`. Third-party calls that throw are wrapped once, in the data layer (`TaskEither.tryCatch`, `guardNetwork`), and mapped to a typed failure. Interface methods that return an `Either` are `@useResult`, and `unused_result` is an analyzer error, so a dropped failure does not compile; a deliberate discard is written `final _ = await call();`. JSON is decoded with `decodeJson*`, which return `Option`.

## Consequences

More ceremony at call sites (`match`, pattern matching). The code has no `!`, `as` or `throw` outside a short, documented allowlist (`footguns_test.dart`); the only code allowed to refuse to continue runs before `runApp`.
