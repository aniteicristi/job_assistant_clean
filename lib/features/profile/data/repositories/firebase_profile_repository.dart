import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:job_assistant_clean/core/shared/domain/entities/result.dart';
import 'package:job_assistant_clean/core/shared/domain/errors/unknown_entity_error.dart';
import 'package:job_assistant_clean/features/profile/data/models/profile_model.dart';
import 'package:job_assistant_clean/features/profile/domain/contracts/profile_repository.dart';

class FirebaseProfileRepository extends ProfileRepository {
  FirebaseProfileRepository(this.firestore)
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
  Future<GetProfileResult> getProfile() async {
    final userId = FirebaseAuth.instance.currentUser?.uid;

    if (userId == null) {
      return failure(UnknownEntityError('User not found'));
    }

    final profile = await _profileCollection.doc(userId).get();
    return success(profile.data()?.toEntity());
  }
}
