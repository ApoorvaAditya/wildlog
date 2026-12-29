# 12. Logs are scrubbed before they are reported, and gated per environment

Status: accepted

## Context

Logs and crash reports leak personal data, and noisy production logs cost money.

## Decision

`AppLogger` takes a message and structured `fields`. The chain, outermost first, is `ScrubbingAppLogger` (redacts emails, tokens, card numbers, ..., and values under sensitive keys), `CrashReportingAppLogger` (warnings become breadcrumbs, errors reports) and `ConsoleAppLogger`. Only the console follows the environment's `LogPolicy` (debug and readable in development, JSON from info in staging, JSON from warning in production); errors always reach the reporter. Sentry's own capture is scrubbed in `beforeSend`.

## Consequences

Scrubbing is a safety net: log ids and states, not user content. Logged errors are replaced by a `ScrubbedError` that keeps the type name and the stack trace.
