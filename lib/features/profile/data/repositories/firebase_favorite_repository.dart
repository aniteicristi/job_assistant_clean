import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:job_assistant_clean/features/companies/domain/entities/company_entity.dart';
import 'package:job_assistant_clean/features/profile/data/models/profile_model.dart';
import 'package:job_assistant_clean/features/profile/domain/contracts/favorite_repository.dart';
import 'package:injectable/injectable.dart';

@Singleton(as: FavoriteRepository)
class FirebaseFavoriteRepository extends FavoriteRepository {
  FirebaseFavoriteRepository()
    : _profileCollection = FirebaseFirestore.instance
          .collection('profile')
          .withConverter(
            fromFirestore: (snapshot, _) =>
                ProfileModel.fromJson(snapshot.data()!),
            toFirestore: (ProfileModel model, _) => model.toJson(),
          );

  final CollectionReference<ProfileModel> _profileCollection;

  @override
  Future<bool> isFavorite({
    required String userId,
    required CompanyEntity company,
  }) async {
    final profile = await _profileCollection.doc(userId).get();
    final profileData = profile.data();

    return profileData?.favorites.contains(company.id) ?? false;
  }

  @override
  Future<void> setFavorite({
    required String userId,
    required CompanyEntity company,
    required bool isFavorite,
  }) async {
    final profile = await _profileCollection.doc(userId).get();
    final profileData = profile.data();

    if (profileData == null) {
      return;
    }

    final newFavorites = profileData.favorites.toSet();

    if (isFavorite) {
      newFavorites.add(company.id);
    } else {
      newFavorites.remove(company.id);
    }

    await _profileCollection.doc(userId).update({
      'favorites': newFavorites.toList(),
    });
  }
}
