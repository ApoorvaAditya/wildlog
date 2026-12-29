# 11. The tooling enforces the rules

Status: accepted

## Context

Written guidelines drift. A rule that is not checked will be broken.

## Decision

`analysis/strict.yaml` is the single analyzer configuration: unawaited futures, `BuildContext` after `await`, unclosed sinks, dynamic calls, `default` in a `switch`, ignored results and `print` are errors. `test/architecture/` scans the source for the rest (shape of validated types, `!`/`as`/`throw`/`late`, `void` in `Either`, raw colours and text, string routes, wall-clock time, concrete DI registrations, loose dependencies, unjustified `ignore`s). Line coverage is 100% for the app and every package. A pre-commit hook (opt-in, `tool/install_hooks.dart`) and CI run the checks.

## Consequences

Exceptions are written down with a reason in the test's allowlist, next to the rule, instead of being silently tolerated.
