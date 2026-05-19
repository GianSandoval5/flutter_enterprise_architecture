import 'package:dio/dio.dart';
import 'package:flutter_enterprise_architecture/core/config/app_environment.dart';
import 'package:flutter_enterprise_architecture/core/network/api_client.dart';
import 'package:flutter_enterprise_architecture/core/network/dio_factory.dart';
import 'package:flutter_enterprise_architecture/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_enterprise_architecture/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/usecases/sign_in_use_case.dart';
import 'package:flutter_enterprise_architecture/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_enterprise_architecture/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:flutter_enterprise_architecture/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:flutter_enterprise_architecture/features/profile/domain/repositories/profile_repository.dart';
import 'package:flutter_enterprise_architecture/features/profile/domain/usecases/get_profile_use_case.dart';
import 'package:flutter_enterprise_architecture/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future<void> configureDependencies(AppEnvironment environment) async {
  if (getIt.isRegistered<AppEnvironment>()) {
    await getIt.reset();
  }

  getIt.registerSingleton<AppEnvironment>(environment);
  getIt.registerLazySingleton<Dio>(() => DioFactory.create(environment));
  getIt.registerLazySingleton<ApiClient>(() => ApiClient(getIt<Dio>()));

  getIt.registerLazySingleton<AuthRemoteDataSource>(
    FakeAuthRemoteDataSource.new,
  );
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt<AuthRemoteDataSource>()),
  );
  getIt.registerFactory(() => SignInUseCase(getIt<AuthRepository>()));
  getIt.registerFactory(() => AuthCubit(getIt<SignInUseCase>()));

  getIt.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(getIt<ProfileRemoteDataSource>()),
  );
  getIt.registerFactory(() => GetProfileUseCase(getIt<ProfileRepository>()));
  getIt.registerFactory(() => ProfileCubit(getIt<GetProfileUseCase>()));
}
