import 'package:job_assistant_clean/features/favorites/domain/contracts/favorite_repository_contract.dart';
import 'package:job_assistant_clean/features/profile/domain/contracts/profile_repository.dart';

class SetIsFavoriteCompanyUsecase {
  SetIsFavoriteCompanyUsecase(this.favoriteRepository, this.profileRepository);

  final FavoriteRepository favoriteRepository;
  final ProfileRepository profileRepository;

  Future<void> call(String companyId, bool isFavorite) async {
    final (profile, _) = await profileRepository.getProfile();
    if (profile == null) {
      return;
    }

    await favoriteRepository.setFavorite(
      userId: profile.id,
      companyId: companyId,
      isFavorite: isFavorite,
    );
  }
}
