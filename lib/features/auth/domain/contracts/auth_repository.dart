import 'package:job_assistant_clean/core/shared/domain/entities/result.dart';
import 'package:job_assistant_clean/core/shared/domain/errors/app_error.dart';
import 'package:job_assistant_clean/features/auth/domain/entities/authentication_status_entity.dart';

abstract class AuthRepository {
  Future<Result<AuthenticationStatusEntity, AppError>> passwordSignIn(
    String email,
    String password,
  );

  Future<Result<void, AppError>> passwordSignUp(String email, String password);

  void signOut();

  AuthenticationStatusEntity authenticationStatus();
}
