# Architecture

This starter uses feature-first Clean Architecture. Each feature owns its data,
domain, and presentation layers while `core/` contains cross-cutting
infrastructure.

## Layers

- `presentation`: pages, widgets, Cubits, UI state.
- `domain`: entities, repository contracts, use cases.
- `data`: DTOs/models, remote/local data sources, repository implementations.
- `core`: dependency injection, routing, networking, environment config, theme,
  and shared error types.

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
