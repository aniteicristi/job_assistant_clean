import 'package:injectable/injectable.dart';
import 'package:job_assistant_clean/core/auth/data/repositories/firebase_auth_repository.dart';
import 'package:job_assistant_clean/core/auth/domain/contracts/auth_repository.dart';
import 'package:job_assistant_clean/core/auth/domain/usecases/get_auth_status_usecase.dart';
import 'package:job_assistant_clean/core/auth/domain/usecases/login_usecase.dart';
import 'package:job_assistant_clean/core/auth/domain/usecases/sign_out_usecase.dart';

@module
abstract class AuthModule {
  @Singleton(as: AuthRepository)
  FirebaseAuthRepository get firebaseAuthRepository;

  @injectable
  GetAuthStatusUsecase get getAuthStatusUsecase;

  @injectable
  SignInUsecase get passwordSignInUsecase;

  @injectable
  SignOutUsecase get signOutUsecase;
}
