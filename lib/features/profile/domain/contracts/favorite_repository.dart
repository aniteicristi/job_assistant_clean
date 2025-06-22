import 'package:job_assistant_clean/features/companies/domain/entities/company_entity.dart';

abstract class FavoriteRepository {
  Future<bool> isFavorite({
    required String userId,
    required CompanyEntity company,
  });

  Future<void> setFavorite({
    required String userId,
    required CompanyEntity company,
    required bool isFavorite,
  });
}
