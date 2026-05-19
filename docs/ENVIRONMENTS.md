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
