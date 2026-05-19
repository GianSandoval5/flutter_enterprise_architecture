# Feature Guide

Use this checklist when adding a feature.

## 1. Create the module

```text
lib/features/orders/
  data/
    datasources/
    mappers/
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

## 2. Define the domain first

- Add entities without Flutter imports.
- Add repository contracts in `domain/repositories`.
- Add use cases that validate business rules before touching data sources.
- Return `Result<T>` from repository contracts.

## 3. Implement data boundaries

- Keep DTO parsing in `data/models`.
- Keep API/local storage calls in `data/datasources`.
- Convert infrastructure exceptions into domain failures in repositories.
- Keep Dio, secure storage, databases, and SDKs out of domain code.

## 4. Register dependencies

Add data sources, repositories, use cases, and Cubits in
`core/di/service_locator.dart`.

## 5. Add routes

Expose feature pages in `core/routing/app_router.dart`. Protected routes should
respect the current `AuthCubit` state.

## 6. Test the boundaries

Minimum tests for a production feature:

- Use case unit tests.
- Repository tests for success and exception mapping.
- Cubit tests for loading/success/failure states.
- Widget test for the primary user flow.
