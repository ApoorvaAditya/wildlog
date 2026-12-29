# Architecture

How the pieces fit together. The *why* of each choice is in the
[decision records](adr/README.md); the rules for changing the code are in
[`AGENTS.md`](../AGENTS.md). The diagrams render on GitHub.

## Layers inside a feature

Dependencies point inward. Domain knows nothing about Flutter, storage or the
network; data implements the domain's interfaces.

```mermaid
flowchart LR
  subgraph Presentation
    P[Pages and widgets<br/>HookWidget]
    B[Blocs<br/>sealed events and states]
  end
  subgraph Application
    U[Use cases<br/>one per file]
  end
  subgraph Domain
    E[Entities and value objects]
    F[Failures<br/>sealed unions]
    R[Repository interfaces]
  end
  subgraph Data
    RI[Repository implementations]
    DS[Data sources<br/>interfaces]
    DTO[DTOs]
  end
  P --> B --> U --> R
  U --> E
  R --> F
  RI -. implements .-> R
  RI --> DS
  DS --> DTO
  DTO -- toDomain returns Option --> E
```

## What a call returns

Nothing throws across a boundary. Third-party exceptions are caught once, in
the data layer, and become typed failures.

```mermaid
flowchart LR
  L[Library call<br/>may throw] -->|TaskEither.tryCatch<br/>guardNetwork| DSf[Data source<br/>Either of StorageFailure or NetworkFailure]
  DSf --> Repo[Repository<br/>maps to the feature failure<br/>and logs it]
  Repo -->|Either of FeatureFailure| UC[Use case]
  UC --> Bloc
  Bloc -->|sealed state| UI[Screen<br/>exhaustive switch]
```

## Packages

`app_core` is the shared kernel (pure Dart). Everything else is opt in: the app
depends only on what it uses.

```mermaid
flowchart TB
  App[Template app<br/>lib/]
  Core[app_core<br/>interfaces, value objects,<br/>logging, storage, session, clock]
  App --> Core
  App --> Responsive[app_responsive]
  subgraph Opt-in packages
    Auth[app_auth] --> Core
    Supabase[app_supabase] --> Auth
    Push[app_push] --> Core
    PushFcm[app_push_fcm] --> Push
    Purchases[app_purchases] --> Core
    Ads[app_ads] --> Core
    Privacy[app_privacy] --> Core
    Biometrics[app_biometrics] --> Core
    Onboarding[app_onboarding] --> Core
    Update[app_update] --> Core
    DesktopUpdate[app_desktop_update] --> Core
    Sheets[app_sheets] --> Core
    Sheets --> Responsive
    Others[analytics, deep links, feature flags,<br/>file access, network images, notifications,<br/>permissions, share, shortcuts, skeleton,<br/>store prompts, url, desktop shell] --> Core
  end
  App -. opts in via path dependency and a generated module .-> Auth
```

## Startup

```mermaid
sequenceDiagram
  participant Main as main
  participant Boot as bootstrap
  participant DI as get_it and injectable
  participant App
  Main->>Boot: bootstrap(App.new)
  Boot->>Boot: error screen, error handlers, URL strategy
  Boot->>Boot: AppConfig.parse (validated build config)
  Boot->>DI: configureDependencies (typestate: storage, reporter, logger ready)
  alt config or setup failed
    Boot->>Main: StartupErrorApp (localized, never a crash)
  else ok
    Boot->>App: runApp
    App->>App: settings loaded, native splash removed
  end
```

## Requests

```mermaid
sequenceDiagram
  participant C as Caller
  participant D as Dio
  participant A as AuthInterceptor
  participant T as TokenRefreshInterceptor
  participant S as Server
  C->>D: request
  D->>A: attach bearer token
  A->>S: request
  S-->>T: 401
  T->>T: one shared refresh for all concurrent 401s
  T->>S: retry once with the new token
  S-->>C: response (or the 401 if refresh is rejected or unsupported)
```

## Who is signed in

```mermaid
flowchart LR
  AuthService[AuthService<br/>backend adapter] --> Status[SessionStatus]
  Status --> Router[Router redirect<br/>AuthRoutePolicy]
  Status --> Cleaner[SessionDataCleaner<br/>erases user-scoped stores on sign-out]
  Status --> AppKey[App rebuilds the router<br/>when the user changes]
  Refresher[TokenRefresher] --> AuthService
  Expiry[SessionExpiryListener<br/>signs out] --> AuthService
```
