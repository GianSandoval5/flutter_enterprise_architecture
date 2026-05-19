# Architecture

This starter uses feature-first Clean Architecture. Each feature owns its data,
domain, and presentation layers while `core/` contains cross-cutting
infrastructure.

## Layers

- `presentation`: pages, widgets, Cubits, UI state.
- `domain`: entities, repository contracts, use cases.
- `data`: DTOs/models, remote/local data sources, repository implementations.
- `core`: dependency injection, routing, networking, environment config, theme,
  secure storage, token injection, and shared error types.

## Dependency Rule

Dependencies point inward:

```text
presentation -> domain
data -> domain
core -> framework/infrastructure
```

The domain layer does not import Flutter, Dio, routing, storage, or UI code.

## Feature Boundaries

A new feature should start with:

```text
lib/features/orders/
  data/
    datasources/
    models/
    repositories/
  domain/
    entities/
    repositories/
    usecases/
  presentation/
    cubit/
    pages/
    widgets/
```

Register the feature in `core/di/service_locator.dart` and expose routes from
`core/routing/app_router.dart`.

## Session Flow

```text
LoginPage
  -> AuthCubit
  -> SignInUseCase
  -> AuthRepository
  -> AuthRemoteDataSource
  -> AuthLocalDataSource
  -> SecureStorageService
```

Authenticated REST calls do not read session state directly. `AuthInterceptor`
asks `AuthTokenProvider` for the current token and injects the Bearer header.

## Route Protection

`AppRouter` listens to `AuthCubit` and redirects:

- unauthenticated users to `/login`
- authenticated users away from `/login` to `/dashboard`

This keeps route access centralized instead of scattering auth checks across
pages.

## Architecture Decisions

- [ADR 0001: Feature-First Clean Architecture](adr/0001-feature-first-clean-architecture.md)
- [ADR 0002: Manual Model Mapping](adr/0002-manual-model-mapping.md)
- [ADR 0003: Session Storage and Token Injection](adr/0003-session-storage-and-token-injection.md)
