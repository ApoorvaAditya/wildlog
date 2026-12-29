# 13. One shared refresh when the server answers 401

Status: accepted

## Context

Several requests fail together when a token expires; refreshing once per request storms the backend and can invalidate the refresh token.

## Decision

`TokenRefreshInterceptor` renews through a `TokenRefresher` (an app_core interface; the template's default cannot refresh), shares one in-flight refresh, retries the request once with the new token, retries a late 401 for an older token without refreshing again, and never loops (retried requests are marked). A rejected refresh tells the app through `SessionExpiryListener`; a temporary failure keeps the user signed in.

## Consequences

The refresher must not call the API through the same `Dio` unless it marks the request `skipTokenRefresh`.
