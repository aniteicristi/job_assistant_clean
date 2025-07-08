import 'package:job_assistant_clean/features/profile/domain/contracts/profile_repository.dart';

class GetProfileUsecase {
  GetProfileUsecase(this.profileRepository);

  final ProfileRepository profileRepository;

  Future<GetProfileResult> call() async {
    return profileRepository.getProfile();
  }
}
