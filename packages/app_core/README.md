# app_core

Shared kernel used by the app and every optional package in `packages/`.

- `ValueFailure<T>`: why raw input could not become a value object.
- `UseCase<F, R, P>` / `NoParams`: contract for application use cases.
- `AppLogger`: logging interface.
- `KeyValueStorage` / `KeyValueStorageFactory`: per-feature local storage.

Pure Dart: no Flutter, no storage or network packages. Implementations live
in the app's `lib/infrastructure/` or in optional packages.
