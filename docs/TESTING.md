# Testing Strategy

Recommended coverage by layer:

- Domain use cases: pure unit tests with repository fakes.
- Data repositories: tests that verify exception-to-failure mapping.
- Data sources: contract tests around serialization and API client calls.
- Presentation: Cubit tests and widget tests for important user flows.
- Routing/session: widget tests with injected in-memory storage.

Included examples:

- `test/features/auth/domain/usecases/sign_in_use_case_test.dart`
- `test/features/auth/data/repositories/auth_repository_impl_test.dart`
- `test/features/auth/presentation/cubit/auth_cubit_test.dart`
- `test/widget_test.dart`

CI runs dependency install, formatting check, static analysis, and coverage:

```bash
flutter pub get
dart format --set-exit-if-changed lib test
flutter analyze
flutter test --coverage
```
