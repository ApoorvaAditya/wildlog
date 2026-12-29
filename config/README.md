# Environment config

One file per environment, passed at build/run time:

```bash
fvm flutter run --dart-define-from-file=config/development.json
fvm flutter build web --dart-define-from-file=config/production.json
```

Values are compiled into the app binary. **They are not secret**: never put
API keys, tokens or passwords here. A Sentry DSN and public API URLs are fine.

| Key | Required | Meaning |
|-----|----------|---------|
| `APP_ENV` | yes (`development` when omitted) | `development`, `staging` or `production` |
| `API_BASE_URL` | staging/production | Absolute `http(s)` base URL of the backend |
| `SENTRY_DSN` | no | Empty disables crash reporting |

`AppConfig.fromEnvironment()` validates these at startup; invalid config shows
the startup error screen instead of running with bad values.
