# 9. Typed routes, with an auth gate decided by a pure policy

Status: accepted

## Context

String paths break silently, and "who may see this screen" must not be scattered through pages.

## Decision

Routes are `GoRouteData` classes (`go_router_builder`). Gating is an `AuthRoutePolicy` (app_core, pure Dart): open by default, or gated with sign-in and home locations that are checked to be internal. `redirect` is re-evaluated when the `SessionStatus` changes. The router (and so every screen and bloc) is rebuilt when the signed-in user changes. A `from` parameter is only followed if it is an internal location, so it cannot become an open redirect.

## Consequences

The template ships no sign-in screen, because it depends on the backend; `app_auth` provides the adapters (`AuthSessionStatus`, `AuthServiceTokenRefresher`, `SignOutSessionExpiryListener`).
