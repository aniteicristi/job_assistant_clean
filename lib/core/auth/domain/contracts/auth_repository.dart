import 'package:job_assistant_clean/core/shared/domain/entities/result.dart';
import 'package:job_assistant_clean/core/shared/domain/errors/app_error.dart';
import 'package:job_assistant_clean/core/auth/domain/entities/authentication_status_entity.dart';
import 'package:job_assistant_clean/core/shared/domain/contracts/repository_interface.dart';

abstract class AuthRepository implements Repository {
  Future<Result<AuthenticationStatusEntity, AppError>> passwordSignIn(
    String email,
    String password,
  );

  Future<Result<void, AppError>> passwordSignUp(String email, String password);

  void signOut();

  AuthenticationStatusEntity authenticationStatus();
}
