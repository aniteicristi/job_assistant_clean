import 'package:injectable/injectable.dart';
import 'package:job_assistant_clean/core/auth/data/repositories/firebase_auth_repository.dart';
import 'package:job_assistant_clean/core/auth/domain/contracts/auth_repository.dart';
import 'package:job_assistant_clean/core/auth/domain/usecases/is_signed_in_usecase.dart';
import 'package:job_assistant_clean/core/auth/domain/usecases/login_usecase.dart';
import 'package:job_assistant_clean/core/auth/domain/usecases/sign_out_usecase.dart';

@module
abstract class AuthModule {
  @Singleton(as: AuthRepository)
  FirebaseAuthRepository get firebaseAuthRepository;

  @injectable
  IsSignedInUsecase get isSignedInUsecase;

  @injectable
  SignInUsecase get passwordSignInUsecase;

  @injectable
  SignOutUsecase get signOutUsecase;
}
