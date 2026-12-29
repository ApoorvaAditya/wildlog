# 6. Local storage: namespaced key-value stores with versioned data

Status: accepted

## Context

Apps need small local stores (settings, caches) that survive app updates and can be erased on request.

## Decision

`KeyValueStorage` (Hive today) is opened per `StorageNamespace`, a closed enum with spelled-out store names, pinned by tests. A namespace's schema version is `migrations.length + 1`; opening a store runs pending migrations and refuses data from a newer app. Each namespace has a `StorageScope`: `device` data survives sign-out, `user` data is erased by it. Secrets go in `SecureStorage`. Every operation returns an `Either<StorageFailure, ...>`.

## Consequences

Changing a stored shape means appending a migration, never editing a shipped one. A store that cannot be opened stops startup with a localized error screen rather than running on bad data.
