import 'package:job_assistant_clean/core/auth/domain/contracts/auth_repository.dart';
import 'package:job_assistant_clean/core/shared/domain/contracts/usecase_contract.dart';

class SignOutUsecase implements Usecase {
  SignOutUsecase(this.authRepository);

  final AuthRepository authRepository;

  void call() => authRepository.signOut();
}
