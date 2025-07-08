import 'package:injectable/injectable.dart';
import 'package:job_assistant_clean/features/favorites/data/repositories/firebase_favorite_repository.dart';
import 'package:job_assistant_clean/features/favorites/domain/contracts/favorite_repository_contract.dart';
import 'package:job_assistant_clean/features/favorites/domain/usecase/get_is_favorite_company_usecase.dart';
import 'package:job_assistant_clean/features/favorites/domain/usecase/set_is_favorite_company_usecase.dart';

@module
abstract class FavoritesModule {
  @Singleton(as: FavoriteRepository)
  FirebaseFavoriteRepository get firebaseFavoriteRepository;

  @injectable
  GetIsFavoriteCompanyUsecase get getIsFavoriteUsecase;

  @injectable
  SetIsFavoriteCompanyUsecase get setIsFavoriteUsecase;
}
