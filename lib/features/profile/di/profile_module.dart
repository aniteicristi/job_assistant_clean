import 'package:injectable/injectable.dart';
import 'package:job_assistant_clean/features/profile/data/repositories/firebase_favorite_repository.dart';
import 'package:job_assistant_clean/features/profile/data/repositories/firebase_profile_repository.dart';
import 'package:job_assistant_clean/features/profile/domain/contracts/favorite_repository.dart';
import 'package:job_assistant_clean/features/profile/domain/contracts/profile_repository.dart';

@module
abstract class ProfileModule {
  @Singleton(as: FavoriteRepository)
  FirebaseFavoriteRepository get firebaseFavoriteRepository;

  @Singleton(as: ProfileRepository)
  FirebaseProfileRepository get firebaseProfileRepository;
}
