# 15. Desktop updates from a static HTTPS feed

Status: accepted

## Context

Apps distributed outside the stores need to learn that a new version exists; the stores do not do it for them.

## Decision

`app_desktop_update` reads a JSON feed (latest release, per-platform downloads, optional minimum version) that you host on any static HTTPS server, compares it with the installed version and reports `upToDate`, `available` or `required`; the app sends the user to the download page. Feed and download URLs must be `https`, the feed size is limited, and everything untrusted becomes a `badFeed` failure.

## Consequences

It does not install in place. Sparkle (macOS) and WinSparkle (Windows) can do that behind the same `DesktopUpdateChecker` interface, at the cost of native setup and signing keys (kept in CI secrets); they do not cover Linux, which the feed does.
