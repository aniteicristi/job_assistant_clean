import 'package:job_assistant_clean/core/auth/domain/contracts/auth_repository.dart';
import 'package:job_assistant_clean/core/auth/domain/entities/authentication_status_entity.dart';
import 'package:job_assistant_clean/core/shared/domain/contracts/usecase_contract.dart';
import 'package:job_assistant_clean/core/shared/util/extensions/cast_as_extension.dart';
import 'package:job_assistant_clean/features/favorites/domain/contracts/favorite_repository.dart';

class SetIsFavoriteCompanyUsecase implements Usecase {
  SetIsFavoriteCompanyUsecase(this.favoriteRepository, this.authRepository);

  final FavoriteRepository favoriteRepository;
  final AuthRepository authRepository;

  Future<void> call(String companyId, bool isFavorite) async {
    final status = authRepository.authenticationStatus();

    if (status.isUnauthenticated) {
      return;
    }

    await favoriteRepository.setFavorite(
      userId: status.as<AuthenticatedStatusEntity>()!.userId,
      companyId: companyId,
      isFavorite: isFavorite,
    );
  }
}
