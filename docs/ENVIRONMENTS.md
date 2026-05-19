# Environments

Runtime configuration lives in `core/config/app_environment.dart`.

Supported values:

- `dev`
- `staging`
- `prod`

Run examples:

```bash
flutter run --dart-define=ENV=dev
flutter run --dart-define=ENV=staging --dart-define=API_BASE_URL=https://staging-api.example.com
flutter run --release --dart-define=ENV=prod --dart-define=API_BASE_URL=https://api.example.com
```

Network logs are enabled for `dev` and `staging` in debug mode, and disabled for
`prod`.

## Suggested Flavor Mapping

For production apps, map build flavors to these runtime environments:

```text
dev      -> internal QA builds
staging  -> release-candidate builds against staging services
prod     -> store builds against production services
```

Keep secrets out of source control. Use CI/CD environment variables or platform
secret managers to provide `API_BASE_URL` and any backend-specific values.
