import 'package:job_assistant_clean/core/shared/domain/errors/app_error.dart';
import 'package:job_assistant_clean/features/auth/domain/entities/auth_errors.dart';

enum FirebaseAuthErrorType {
  userNotFound('user-not-found'),
  wrongPassword('wrong-password'),
  emailAlreadyInUse('email-already-in-use'),
  weakPassword('weak-password'),
  invalidEmail('invalid-email'),
  userDisabled('user-disabled'),
  tooManyRequests('too-many-requests'),
  networkRequestFailed('network-request-failed'),
  unknown('unknown');

  const FirebaseAuthErrorType(this.code);

  final String code;

  static FirebaseAuthErrorType fromCode(String code) {
    return FirebaseAuthErrorType.values.firstWhere(
      (type) => type.code == code,
      orElse: () => FirebaseAuthErrorType.unknown,
    );
  }

  AppError toAppError() => switch (this) {
    FirebaseAuthErrorType.userNotFound => UserNotFoundError(),
    FirebaseAuthErrorType.wrongPassword => WrongPasswordError(),
    FirebaseAuthErrorType.emailAlreadyInUse => EmailAlreadyInUseError(),
    FirebaseAuthErrorType.weakPassword => WeakPasswordError(),
    FirebaseAuthErrorType.invalidEmail => InvalidEmailError(),
    FirebaseAuthErrorType.userDisabled => UserDisabledError(),
    FirebaseAuthErrorType.tooManyRequests => TooManyRequestsError(),
    FirebaseAuthErrorType.networkRequestFailed => NetworkRequestFailedError(),
    FirebaseAuthErrorType.unknown => UnknownAuthenticationError(),
  };
}
