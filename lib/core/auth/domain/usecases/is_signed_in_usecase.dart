import 'package:job_assistant_clean/core/auth/domain/contracts/auth_repository.dart';
import 'package:job_assistant_clean/core/auth/domain/entities/authentication_status_entity.dart';

class IsSignedInUsecase {
  IsSignedInUsecase(this.authRepository);

  final AuthRepository authRepository;

  bool call() =>
      authRepository.authenticationStatus() is AuthenticatedStatusEntity;
}
