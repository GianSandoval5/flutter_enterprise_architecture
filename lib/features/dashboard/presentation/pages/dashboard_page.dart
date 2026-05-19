import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_enterprise_architecture/core/routing/app_routes.dart';
import 'package:flutter_enterprise_architecture/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_enterprise_architecture/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_enterprise_architecture/features/dashboard/domain/entities/dashboard_metric.dart';
import 'package:flutter_enterprise_architecture/shared/widgets/app_info_card.dart';
import 'package:go_router/go_router.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  static const _metrics = [
    DashboardMetric(
      title: 'Architecture',
      value: 'Clean + feature-first',
      icon: Icons.account_tree_outlined,
    ),
    DashboardMetric(
      title: 'Networking',
      value: 'Dio + API contracts',
      icon: Icons.cloud_sync_outlined,
    ),
    DashboardMetric(
      title: 'Testing',
      value: 'Unit + widget ready',
      icon: Icons.fact_check_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == AuthStatus.unauthenticated) {
          context.go(AppRoutes.login);
        }

        if (state.status == AuthStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage ?? 'Session failed')),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Enterprise Starter'),
          actions: [
            IconButton(
              tooltip: 'Profile',
              onPressed: () => context.go(AppRoutes.profile),
              icon: const Icon(Icons.person_outline),
            ),
            BlocBuilder<AuthCubit, AuthState>(
              builder: (context, state) {
                return IconButton(
                  tooltip: 'Sign out',
                  onPressed: state.status == AuthStatus.loading
                      ? null
                      : context.read<AuthCubit>().signOut,
                  icon: const Icon(Icons.logout),
                );
              },
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              'Production-ready Flutter baseline',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            const Text(
              'A reference app that demonstrates dependency injection, '
              'routing, error mapping, use cases, repositories, and REST data.',
            ),
            const SizedBox(height: 24),
            LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 760;
                return GridView.count(
                  crossAxisCount: isWide ? 3 : 1,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: isWide ? 2.5 : 4.5,
                  children: [
                    for (final metric in _metrics)
                      AppInfoCard(
                        title: metric.title,
                        description: metric.value,
                        icon: metric.icon,
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            const AppInfoCard(
              title: 'Session architecture',
              description: 'Sign-in persists the token in secure storage, '
                  'Dio attaches Bearer automatically, and logout clears state.',
              icon: Icons.verified_user_outlined,
            ),
            const SizedBox(height: 16),
            const AppInfoCard(
              title: 'Module boundaries',
              description: 'Each feature owns data, domain, and presentation. '
                  'Core contains cross-cutting infrastructure only.',
              icon: Icons.layers_outlined,
            ),
            const SizedBox(height: 16),
            const AppInfoCard(
              title: 'Environment driven',
              description: 'Run with --dart-define=ENV=dev|staging|prod and '
                  '--dart-define=API_BASE_URL=https://api.example.com.',
              icon: Icons.tune_outlined,
            ),
          ],
        ),
      ),
    );
  }
}
