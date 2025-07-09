import 'package:job_assistant_clean/core/shared/domain/contracts/repository_interface.dart';
import 'package:job_assistant_clean/core/shared/domain/errors/app_error.dart';
import 'package:job_assistant_clean/core/shared/domain/entities/result.dart';

typedef GetFavoriteCompanyIdsResult = Result<List<String>, AppError>;

abstract class FavoriteRepository implements Repository {
  Future<bool> isFavorite({required String userId, required String companyId});

  Future<void> setFavorite({
    required String userId,
    required String companyId,
    required bool isFavorite,
  });

  Future<GetFavoriteCompanyIdsResult> getFavoriteCompanyIds({
    required String userId,
  });
}
