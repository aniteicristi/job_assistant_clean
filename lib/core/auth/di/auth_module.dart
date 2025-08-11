import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:job_assistant_clean/core/auth/data/repositories/firebase_auth_repository.dart';
import 'package:job_assistant_clean/core/auth/domain/contracts/auth_repository.dart';
import 'package:job_assistant_clean/core/auth/domain/usecases/get_auth_status_usecase.dart';
import 'package:job_assistant_clean/core/auth/domain/usecases/login_usecase.dart';
import 'package:job_assistant_clean/core/auth/domain/usecases/sign_out_usecase.dart';
import 'package:job_assistant_clean/core/firebase/di/firebase_module.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_module.g.dart';

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) =>
    FirebaseAuthRepository(ref.read(firebaseAuthProvider));

@riverpod
GetAuthStatusUsecase getAuthStatusUsecase(Ref ref) =>
    GetAuthStatusUsecase(ref.read(authRepositoryProvider));

@riverpod
SignInUsecase passwordSignInUsecase(Ref ref) =>
    SignInUsecase(ref.read(authRepositoryProvider));

@riverpod
SignOutUsecase signOutUsecase(Ref ref) =>
    SignOutUsecase(ref.read(authRepositoryProvider));
