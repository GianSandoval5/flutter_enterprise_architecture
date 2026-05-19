# Flutter Enterprise Architecture Starter

A production-ready Flutter architecture starter for enterprise mobile
applications using Clean Architecture, modular features, dependency injection,
API contracts, testing and CI/CD.

## What It Demonstrates

- Clean Architecture with feature-first boundaries.
- Data/domain/presentation separation.
- Dependency injection with `get_it`.
- Declarative navigation with `go_router`.
- REST networking with `dio`.
- Secure session storage with `flutter_secure_storage`.
- Bearer token injection through a Dio interceptor.
- Protected routing based on auth state.
- Typed error handling through exceptions, failures, and `Result<T>`.
- Environment configuration with `--dart-define`.
- Authentication sample flow.
- REST profile sample flow.
- Unit/widget testing examples.
- GitHub Actions CI.

## Structure

```text
lib/
  app/
  core/
    config/
    di/
    errors/
    network/
    routing/
    storage/
    theme/
  features/
    auth/
      data/
      domain/
      presentation/
    dashboard/
    profile/
  shared/
    utils/
    widgets/
test/
docs/
.github/workflows/
```

## Run

```bash
flutter pub get
flutter run --dart-define=ENV=dev
```

Demo credentials:

```text
architect@example.com
Enterprise123
```

## Environments

```bash
flutter run --dart-define=ENV=staging --dart-define=API_BASE_URL=https://staging-api.example.com
flutter run --release --dart-define=ENV=prod --dart-define=API_BASE_URL=https://api.example.com
```

## Documentation

- [Architecture](docs/ARCHITECTURE.md)
- [API contracts](docs/API_CONTRACTS.md)
- [Environments](docs/ENVIRONMENTS.md)
- [Feature guide](docs/FEATURE_GUIDE.md)
- [Security](docs/SECURITY.md)
- [Testing](docs/TESTING.md)

## Architecture Decisions

- [Feature-first Clean Architecture](docs/adr/0001-feature-first-clean-architecture.md)
- [Manual model mapping](docs/adr/0002-manual-model-mapping.md)
- [Session storage and token injection](docs/adr/0003-session-storage-and-token-injection.md)
