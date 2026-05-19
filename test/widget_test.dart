import 'package:flutter_enterprise_architecture/app/app.dart';
import 'package:flutter_enterprise_architecture/core/config/app_environment.dart';
import 'package:flutter_enterprise_architecture/core/di/service_locator.dart';
import 'package:flutter_enterprise_architecture/core/routing/app_router.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes/in_memory_secure_storage_service.dart';

void main() {
  testWidgets('renders enterprise login flow', (tester) async {
    await configureDependencies(
      AppEnvironment.dev,
      secureStorage: InMemorySecureStorageService(),
    );

    await tester.pumpWidget(
      EnterpriseArchitectureApp(router: AppRouter.create()),
    );

    expect(find.text('Flutter Enterprise Architecture'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
  });
}
