import 'package:job_assistant_clean/core/auth/domain/contracts/auth_repository.dart';

class SignOutUsecase {
  SignOutUsecase(this.authRepository);

  final AuthRepository authRepository;

  void call() => authRepository.signOut();
}
