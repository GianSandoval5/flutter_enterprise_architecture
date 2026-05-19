import 'package:flutter_enterprise_architecture/core/errors/failure.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/entities/auth_user.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_enterprise_architecture/features/auth/domain/usecases/sign_in_use_case.dart';
import 'package:flutter_enterprise_architecture/shared/utils/result.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late SignInUseCase useCase;

  setUp(() {
    useCase = SignInUseCase(_SuccessfulAuthRepository());
  });

  test('returns validation failure when email is invalid', () async {
    final result = await useCase(email: 'bad-email', password: 'Enterprise123');

    expect(result, isA<Error<AuthUser>>());
    result.fold(
      onSuccess: (_) => fail('Expected validation failure'),
      onFailure: (failure) => expect(failure, isA<ValidationFailure>()),
    );
  });

  test('returns validation failure when password is too short', () async {
    final result = await useCase(email: 'user@example.com', password: 'short');

    expect(result, isA<Error<AuthUser>>());
    result.fold(
      onSuccess: (_) => fail('Expected validation failure'),
      onFailure: (failure) => expect(failure.message, contains('8')),
    );
  });

  test('delegates valid credentials to repository', () async {
    final result = await useCase(
      email: 'user@example.com',
      password: 'Enterprise123',
    );

    expect(result, isA<Success<AuthUser>>());
  });
}

class _SuccessfulAuthRepository implements AuthRepository {
  @override
  Future<Result<AuthUser?>> getSavedUser() async {
    return const Success(null);
  }

  @override
  Future<Result<AuthUser>> signIn({
    required String email,
    required String password,
  }) async {
    return Success(
      AuthUser(
        id: '1',
        email: email,
        displayName: 'Test User',
        token: 'token',
      ),
    );
  }

  @override
  Future<Result<void>> signOut() async {
    return const Success<void>(null);
  }
}
