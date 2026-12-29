# 5. A pub workspace of opt-in packages

Status: accepted

## Context

Many apps need the same extras (auth, push, purchases, ads, ...) but no app needs all of them, and an app should not ship code it does not use.

## Decision

The repository is a pub workspace: the app plus packages in `packages/`, one lockfile. `app_core` holds the shared kernel; every other package is opt-in (add the dependency, list its generated module). Each package defines an interface plus a default implementation, has its own README and is held to 100% coverage by `tool/check_packages.dart`. `tool/prune_packages.dart` removes the ones an app does not use.

## Consequences

Packages bundle no vendor backend (the app supplies an adapter), which keeps them free to self-host. Cross-package coupling is kept to `app_core` types.
