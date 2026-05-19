import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_enterprise_architecture/core/di/service_locator.dart';
import 'package:flutter_enterprise_architecture/core/routing/app_routes.dart';
import 'package:flutter_enterprise_architecture/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_enterprise_architecture/features/auth/presentation/pages/login_page.dart';
import 'package:flutter_enterprise_architecture/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:flutter_enterprise_architecture/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:flutter_enterprise_architecture/features/profile/presentation/pages/profile_page.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  const AppRouter._();

  static GoRouter create() {
    return GoRouter(
      initialLocation: AppRoutes.login,
      routes: [
        GoRoute(
          path: AppRoutes.login,
          builder: (context, state) => BlocProvider(
            create: (_) => getIt<AuthCubit>(),
            child: const LoginPage(),
          ),
        ),
        GoRoute(
          path: AppRoutes.dashboard,
          builder: (context, state) => const DashboardPage(),
        ),
        GoRoute(
          path: AppRoutes.profile,
          builder: (context, state) => BlocProvider(
            create: (_) => getIt<ProfileCubit>()..loadProfile(),
            child: const ProfilePage(),
          ),
        ),
      ],
    );
  }
}
