import 'package:job_assistant_clean/core/auth/domain/contracts/auth_repository.dart';
import 'package:job_assistant_clean/core/auth/domain/entities/authentication_status_entity.dart';
import 'package:job_assistant_clean/core/shared/domain/contracts/usecase_contract.dart';

class GetAuthStatusUsecase implements Usecase {
  GetAuthStatusUsecase(this.authRepository);

  final AuthRepository authRepository;

  AuthenticationStatusEntity call() => authRepository.authenticationStatus();
}
