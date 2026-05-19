import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_enterprise_architecture/core/routing/app_routes.dart';
import 'package:flutter_enterprise_architecture/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:flutter_enterprise_architecture/features/profile/presentation/cubit/profile_state.dart';
import 'package:flutter_enterprise_architecture/shared/widgets/app_error_view.dart';
import 'package:go_router/go_router.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => context.go(AppRoutes.dashboard),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Profile REST Example'),
      ),
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          return switch (state.status) {
            ProfileStatus.initial || ProfileStatus.loading => const Center(
              child: CircularProgressIndicator(),
            ),
            ProfileStatus.failure => AppErrorView(
              message: state.errorMessage ?? 'Unable to load profile',
              onRetry: context.read<ProfileCubit>().loadProfile,
            ),
            ProfileStatus.loaded => _ProfileContent(state: state),
          };
        },
      ),
    );
  }
}

class _ProfileContent extends StatelessWidget {
  const _ProfileContent({required this.state});

  final ProfileState state;

  @override
  Widget build(BuildContext context) {
    final profile = state.profile!;

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        CircleAvatar(
          radius: 36,
          child: Text(profile.name.isEmpty ? '?' : profile.name[0]),
        ),
        const SizedBox(height: 16),
        Text(
          profile.name,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        Text(
          profile.email,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 24),
        Card(
          child: ListTile(
            leading: const Icon(Icons.business_outlined),
            title: const Text('Company'),
            subtitle: Text(profile.company),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const Icon(Icons.api_outlined),
            title: const Text('Source'),
            subtitle: const Text('GET /users/1 through ApiClient + Dio'),
            trailing: IconButton(
              tooltip: 'Reload',
              onPressed: context.read<ProfileCubit>().loadProfile,
              icon: const Icon(Icons.refresh),
            ),
          ),
        ),
      ],
    );
  }
}
