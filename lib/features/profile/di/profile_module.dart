import 'package:injectable/injectable.dart';
import 'package:job_assistant_clean/features/profile/data/repositories/firebase_profile_repository.dart';
import 'package:job_assistant_clean/features/profile/domain/contracts/profile_repository.dart';
import 'package:job_assistant_clean/features/profile/domain/usecase/get_profile_usecase.dart';

@module
abstract class ProfileModule {
  @Singleton(as: ProfileRepository)
  FirebaseProfileRepository get firebaseProfileRepository;

  @injectable
  GetProfileUsecase get getProfileUsecase;
}
