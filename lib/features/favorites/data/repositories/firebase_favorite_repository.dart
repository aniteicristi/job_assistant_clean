import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:job_assistant_clean/core/shared/domain/entities/result.dart';
import 'package:job_assistant_clean/core/shared/domain/errors/app_error.dart';
import 'package:job_assistant_clean/features/profile/data/models/profile_model.dart';
import 'package:job_assistant_clean/features/favorites/domain/contracts/favorite_repository.dart';

class FirebaseFavoriteRepository extends FavoriteRepository {
  FirebaseFavoriteRepository(this.firestore)
    : _profileCollection = firestore
          .collection('profile')
          .withConverter(
            fromFirestore: (snapshot, _) =>
                ProfileModel.fromJson(snapshot.data()!),
            toFirestore: (ProfileModel model, _) => model.toJson(),
          );

  final FirebaseFirestore firestore;
  final CollectionReference<ProfileModel> _profileCollection;

  @override
  Future<bool> isFavorite({
    required String userId,
    required String companyId,
  }) async {
    final profile = await _profileCollection.doc(userId).get();
    final profileData = profile.data();

    return profileData?.favorites.contains(companyId) ?? false;
  }

  @override
  Future<void> setFavorite({
    required String userId,
    required String companyId,
    required bool isFavorite,
  }) async {
    final profile = await _profileCollection.doc(userId).get();
    final profileData = profile.data();

    if (profileData == null) {
      return;
    }

    final newFavorites = profileData.favorites.toSet();

    if (isFavorite) {
      newFavorites.add(companyId);
    } else {
      newFavorites.remove(companyId);
    }

    await _profileCollection.doc(userId).update({
      'favorites': newFavorites.toList(),
    });
  }

  @override
  Future<GetFavoriteCompanyIdsResult> getFavoriteCompanyIds({
    required String userId,
  }) async {
    try {
      final profile = await _profileCollection.doc(userId).get();
      final profileData = profile.data();

      return success(profileData!.favorites);
    } catch (e) {
      return failure(AppError(e.toString()));
    }
  }
}
