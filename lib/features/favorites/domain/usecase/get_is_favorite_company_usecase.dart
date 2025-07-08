import 'package:job_assistant_clean/features/favorites/domain/contracts/favorite_repository_contract.dart';
import 'package:job_assistant_clean/features/profile/domain/contracts/profile_repository.dart';

class GetIsFavoriteCompanyUsecase {
  GetIsFavoriteCompanyUsecase(this.favoriteRepository, this.profileRepository);

  final FavoriteRepository favoriteRepository;
  final ProfileRepository profileRepository;

  Future<bool> call(String companyId) async {
    final (profile, _) = await profileRepository.getProfile();

    if (profile == null) {
      return false;
    }

    final isFavorite = await favoriteRepository.isFavorite(
      userId: profile.id,
      companyId: companyId,
    );

    return isFavorite;
  }
}
