import 'package:flutter/widgets.dart';
import 'package:flutter_enterprise_architecture/app/app.dart';
import 'package:flutter_enterprise_architecture/core/config/app_environment.dart';
import 'package:flutter_enterprise_architecture/core/di/service_locator.dart';
import 'package:flutter_enterprise_architecture/core/routing/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final environment = AppEnvironment.fromName(
    const String.fromEnvironment('ENV', defaultValue: 'dev'),
  );

  await configureDependencies(environment);

  runApp(EnterpriseArchitectureApp(router: AppRouter.create()));
}
