import 'package:injectable/injectable.dart';
import 'package:job_assistant_clean/features/companies/domain/entities/company_entity.dart';
import 'package:job_assistant_clean/features/profile/domain/contracts/favorite_repository.dart';
import 'package:job_assistant_clean/features/profile/domain/contracts/profile_repository.dart';

@injectable
class GetIsFavoriteUsecase {
  GetIsFavoriteUsecase(this.favoriteRepository, this.profileRepository);

  final FavoriteRepository favoriteRepository;
  final ProfileRepository profileRepository;

  Future<bool> call(CompanyEntity company) async {
    final (profile, _) = await profileRepository.getProfile();

    if (profile != null) {
      return false;
    }

    final isFavorite = await favoriteRepository.isFavorite(
      userId: profile!.id,
      company: company,
    );

    return isFavorite;
  }
}
