import 'package:job_assistant_clean/core/auth/domain/contracts/auth_repository.dart';
import 'package:job_assistant_clean/core/auth/domain/entities/authentication_status_entity.dart';
import 'package:job_assistant_clean/core/shared/domain/contracts/usecase_contract.dart';
import 'package:job_assistant_clean/core/shared/util/extensions/cast_as_extension.dart';
import 'package:job_assistant_clean/features/companies/domain/contracts/company_repository.dart';
import 'package:job_assistant_clean/features/companies/domain/entities/company_entity.dart';
import 'package:job_assistant_clean/features/favorites/domain/contracts/favorite_repository.dart';

class GetFavoriteCompaniesUsecase implements Usecase {
  final FavoriteRepository favoriteRepository;
  final AuthRepository authRepository;
  final CompanyRepository companyRepository;

  GetFavoriteCompaniesUsecase(
    this.favoriteRepository,
    this.authRepository,
    this.companyRepository,
  );

  Future<List<CompanyEntity>> call() async {
    final status = authRepository.authenticationStatus();
    if (status.isUnauthenticated) {
      return [];
    }
    final userId = status.as<AuthenticatedStatusEntity>()!.userId;
    final (favorites, favoritesError) = await favoriteRepository
        .getFavoriteCompanyIds(userId: userId);

    if (favoritesError != null) {
      return [];
    }

    final (companies, _) = await companyRepository.getCompaniesByIds(
      favorites!,
    );

    return companies ?? [];
  }
}
