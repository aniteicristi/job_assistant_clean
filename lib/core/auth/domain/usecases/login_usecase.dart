import 'package:job_assistant_clean/core/shared/domain/entities/result.dart';
import 'package:job_assistant_clean/core/shared/domain/errors/app_error.dart';
import 'package:job_assistant_clean/core/auth/domain/contracts/auth_repository.dart';
import 'package:job_assistant_clean/core/shared/domain/contracts/usecase_contract.dart';

class SignInUsecase implements Usecase {
  SignInUsecase(this.authRepository);

  final AuthRepository authRepository;

  Future<Result<void, AppError>> call(String email, String password) =>
      authRepository.passwordSignIn(email, password);
}
