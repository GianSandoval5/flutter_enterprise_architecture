import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_enterprise_architecture/core/di/service_locator.dart';
import 'package:flutter_enterprise_architecture/core/theme/app_theme.dart';
import 'package:flutter_enterprise_architecture/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:go_router/go_router.dart';

class EnterpriseArchitectureApp extends StatelessWidget {
  const EnterpriseArchitectureApp({required this.router, super.key});

  final GoRouter router;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<AuthCubit>()..restoreSession(),
        ),
      ],
      child: MaterialApp.router(
        title: 'Flutter Enterprise Architecture',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        routerConfig: router,
      ),
    );
  }
}
