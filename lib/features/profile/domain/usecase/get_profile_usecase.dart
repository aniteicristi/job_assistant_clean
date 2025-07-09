import 'package:job_assistant_clean/core/shared/domain/contracts/usecase_contract.dart';
import 'package:job_assistant_clean/features/profile/domain/contracts/profile_repository.dart';

class GetProfileUsecase implements Usecase {
  GetProfileUsecase(this.profileRepository);

  final ProfileRepository profileRepository;

  Future<GetProfileResult> call() async {
    return profileRepository.getProfile();
  }
}
