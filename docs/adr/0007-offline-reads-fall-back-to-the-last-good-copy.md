# 7. Offline reads fall back to the last good copy

Status: accepted

## Context

Users open apps with no connection; showing nothing is worse than showing yesterday's data.

## Decision

`fetchWithFallback` fetches; on success it saves a copy and returns `Cached.fresh`; on a temporary failure (no connection, timeout, server error, unreadable response) it returns the saved copy as `Cached.stale` if it is newer than the `OfflinePolicy` (7 days by default). It never falls back on `unauthorized`, `forbidden`, rejected requests or certificate errors. A cache that cannot be read or written is logged and treated as a miss.

## Consequences

The UI handles both `Cached` cases and offers retry. Writes are not queued yet; that is a separate decision.
