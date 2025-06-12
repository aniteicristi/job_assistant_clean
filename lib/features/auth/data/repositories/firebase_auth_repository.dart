import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:job_assistant_clean/core/shared/domain/entities/result.dart';
import 'package:job_assistant_clean/core/shared/domain/errors/app_error.dart';
import 'package:job_assistant_clean/features/auth/domain/contracts/auth_repository.dart';
import 'package:job_assistant_clean/features/auth/domain/entities/auth_errors.dart';
import 'package:job_assistant_clean/features/auth/domain/entities/authentication_status_entity.dart';
import 'package:job_assistant_clean/features/auth/data/models/enums/firebase_auth_error_type.dart';

@Singleton(as: AuthRepository)
class FirebaseAuthRepository implements AuthRepository {
  final FirebaseAuth _firebaseAuth;

  FirebaseAuthRepository() : _firebaseAuth = FirebaseAuth.instance;

  @override
  Future<Result<AuthenticationStatusEntity, AppError>> passwordSignIn(
    String email,
    String password,
  ) async {
    try {
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (userCredential.user != null) {
        return success(AuthenticatedStatusEntity());
      }

      return failure(UnknownAuthenticationError());
    } on FirebaseAuthException catch (e) {
      return failure(FirebaseAuthErrorType.fromCode(e.code).toAppError());
    }
  }

  @override
  Future<Result<void, AppError>> passwordSignUp(
    String email,
    String password,
  ) async {
    try {
      await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return successEmpty();
    } on FirebaseAuthException catch (e) {
      return failure(FirebaseAuthErrorType.fromCode(e.code).toAppError());
    }
  }

  @override
  void signOut() => _firebaseAuth.signOut();

  @override
  AuthenticationStatusEntity authenticationStatus() =>
      _firebaseAuth.currentUser != null
      ? AuthenticatedStatusEntity()
      : UnauthenticatedStatusEntity();
}
