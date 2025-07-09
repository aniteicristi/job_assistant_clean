import 'package:job_assistant_clean/core/shared/domain/contracts/repository_interface.dart';

abstract class FavoriteRepository implements Repository {
  Future<bool> isFavorite({required String userId, required String companyId});

  Future<void> setFavorite({
    required String userId,
    required String companyId,
    required bool isFavorite,
  });
}
