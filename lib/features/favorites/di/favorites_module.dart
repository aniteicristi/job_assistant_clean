import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:job_assistant_clean/core/auth/di/auth_module.dart';
import 'package:job_assistant_clean/core/firebase/di/firebase_module.dart';
import 'package:job_assistant_clean/features/favorites/data/repositories/firebase_favorite_repository.dart';
import 'package:job_assistant_clean/features/favorites/domain/contracts/favorite_repository.dart';
import 'package:job_assistant_clean/features/favorites/domain/usecase/get_is_favorite_company_usecase.dart';
import 'package:job_assistant_clean/features/favorites/domain/usecase/set_is_favorite_company_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'favorites_module.g.dart';

@Riverpod(keepAlive: true)
FavoriteRepository favoriteRepository(Ref ref) {
  return FirebaseFavoriteRepository(ref.read(firebaseFirestoreProvider));
}

@riverpod
GetIsFavoriteCompanyUsecase getIsFavoriteUsecase(Ref ref) {
  return GetIsFavoriteCompanyUsecase(
    ref.read(favoriteRepositoryProvider),
    ref.read(authRepositoryProvider),
  );
}

@riverpod
SetIsFavoriteCompanyUsecase setIsFavoriteUsecase(Ref ref) {
  return SetIsFavoriteCompanyUsecase(
    ref.read(favoriteRepositoryProvider),
    ref.read(authRepositoryProvider),
  );
}
