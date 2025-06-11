import 'package:injectable/injectable.dart';
import 'package:job_assistant_clean/features/auth/domain/contracts/auth_repository.dart';
import 'package:job_assistant_clean/features/auth/domain/entities/authentication_status_entity.dart';

@injectable
class IsSignedInUsecase {
  IsSignedInUsecase(this.authRepository);

  final AuthRepository authRepository;

  bool call() =>
      authRepository.authenticationStatus() is AuthenticatedStatusEntity;
}
