import 'package:job_assistant_clean/core/shared/domain/errors/app_error.dart';

class UserNotFoundError extends AppError {
  UserNotFoundError() : super('No user found with this email address');
}

class WrongPasswordError extends AppError {
  WrongPasswordError() : super('Incorrect password');
}

class EmailAlreadyInUseError extends AppError {
  EmailAlreadyInUseError()
    : super('An account already exists with this email address');
}

class WeakPasswordError extends AppError {
  WeakPasswordError() : super('Password is too weak');
}

class InvalidEmailError extends AppError {
  InvalidEmailError() : super('Invalid email address format');
}

class UserDisabledError extends AppError {
  UserDisabledError() : super('This user account has been disabled');
}

class TooManyRequestsError extends AppError {
  TooManyRequestsError()
    : super('Too many failed attempts. Please try again later');
}

class NetworkRequestFailedError extends AppError {
  NetworkRequestFailedError()
    : super('Network error. Please check your internet connection');
}

class UnknownAuthenticationError extends AppError {
  UnknownAuthenticationError([String? customMessage])
    : super(customMessage ?? 'An unknown authentication error occurred');
}
