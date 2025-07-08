abstract class FavoriteRepository {
  Future<bool> isFavorite({required String userId, required String companyId});

  Future<void> setFavorite({
    required String userId,
    required String companyId,
    required bool isFavorite,
  });
}
