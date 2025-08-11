import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:job_assistant_clean/core/firebase/di/firebase_module.dart';
import 'package:job_assistant_clean/features/profile/data/repositories/firebase_profile_repository.dart';
import 'package:job_assistant_clean/features/profile/domain/contracts/profile_repository.dart';
import 'package:job_assistant_clean/features/profile/domain/usecase/get_profile_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'profile_module.g.dart';

@riverpod
ProfileRepository profileRepository(Ref ref) {
  return FirebaseProfileRepository(ref.read(firebaseFirestoreProvider));
}

@riverpod
GetProfileUsecase getProfileUsecase(Ref ref) {
  return GetProfileUsecase(ref.read(profileRepositoryProvider));
}
