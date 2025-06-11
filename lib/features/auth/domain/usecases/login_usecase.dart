import 'package:injectable/injectable.dart';
import 'package:job_assistant_clean/core/shared/domain/entities/result.dart';
import 'package:job_assistant_clean/core/shared/domain/errors/app_error.dart';
import 'package:job_assistant_clean/features/auth/domain/contracts/auth_repository.dart';

@injectable
class SignInUsecase {
  SignInUsecase(this.authRepository);

  final AuthRepository authRepository;

  Future<Result<void, AppError>> call(String email, String password) =>
      authRepository.passwordSignIn(email, password);
}
