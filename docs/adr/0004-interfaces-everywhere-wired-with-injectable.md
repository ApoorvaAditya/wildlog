# 4. Interfaces everywhere, wired with injectable

Status: accepted

## Context

Features and services must be replaceable (a backend, a storage engine, a logger) and testable with fakes.

## Decision

Every repository, data source and service is an `abstract interface class`; implementations are registered with `@LazySingleton(as: Interface)` through get_it and injectable. Only `bootstrap.dart` and pages/app root read `getIt`. Async setup happens as part of construction (typestate: an async `static` factory with `@preResolve`), so an uninitialised instance cannot exist.

## Consequences

Consumers never see `Dio`, `Hive` or an SDK type. A test scan rejects services registered as a concrete class. Optional packages are injectable micro-packages listed in `lib/di/injection.dart`.
