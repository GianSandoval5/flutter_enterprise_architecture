# Testing Strategy

Recommended coverage by layer:

- Domain use cases: pure unit tests with repository fakes.
- Data repositories: tests that verify exception-to-failure mapping.
- Data sources: contract tests around serialization and API client calls.
- Presentation: Cubit tests and widget tests for important user flows.

Included examples:

- `test/features/auth/domain/usecases/sign_in_use_case_test.dart`
- `test/widget_test.dart`

CI runs `flutter pub get`, `flutter analyze`, and `flutter test`.
