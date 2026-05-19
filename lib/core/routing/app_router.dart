import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_enterprise_architecture/core/di/service_locator.dart';
import 'package:flutter_enterprise_architecture/core/routing/app_routes.dart';
import 'package:flutter_enterprise_architecture/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_enterprise_architecture/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_enterprise_architecture/features/auth/presentation/pages/login_page.dart';
import 'package:flutter_enterprise_architecture/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:flutter_enterprise_architecture/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:flutter_enterprise_architecture/features/profile/presentation/pages/profile_page.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  const AppRouter._();

  static GoRouter create() {
    final authCubit = getIt<AuthCubit>();

    return GoRouter(
      initialLocation: AppRoutes.login,
      refreshListenable: GoRouterRefreshStream(authCubit.stream),
      redirect: (context, state) {
        final isLoginRoute = state.matchedLocation == AppRoutes.login;

        return switch (authCubit.state.status) {
          AuthStatus.authenticated when isLoginRoute => AppRoutes.dashboard,
          AuthStatus.unauthenticated || AuthStatus.failure
              when !isLoginRoute =>
            AppRoutes.login,
          _ => null,
        };
      },
      routes: [
        GoRoute(
          path: AppRoutes.login,
          builder: (context, state) => const LoginPage(),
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

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
