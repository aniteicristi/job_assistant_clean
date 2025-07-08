// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:firebase_core/firebase_core.dart' as _i982;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:job_assistant_clean/app/mobile/presentation/routing/app_router.dart'
    as _i1067;
import 'package:job_assistant_clean/core/auth/data/repositories/firebase_auth_repository.dart'
    as _i742;
import 'package:job_assistant_clean/core/auth/di/auth_module.dart' as _i64;
import 'package:job_assistant_clean/core/auth/domain/contracts/auth_repository.dart'
    as _i708;
import 'package:job_assistant_clean/core/auth/domain/usecases/is_signed_in_usecase.dart'
    as _i254;
import 'package:job_assistant_clean/core/auth/domain/usecases/login_usecase.dart'
    as _i605;
import 'package:job_assistant_clean/core/auth/domain/usecases/sign_out_usecase.dart'
    as _i697;
import 'package:job_assistant_clean/core/firebase/di/firebase_module.dart'
    as _i321;
import 'package:job_assistant_clean/features/companies/data/repositories/firebase_company_repository.dart'
    as _i659;
import 'package:job_assistant_clean/features/companies/data/repositories/local_company_repository.dart'
    as _i652;
import 'package:job_assistant_clean/features/companies/di/companies_module.dart'
    as _i635;
import 'package:job_assistant_clean/features/companies/domain/contracts/company_repository.dart'
    as _i566;
import 'package:job_assistant_clean/features/companies/domain/usecases/get_companies_usecase.dart'
    as _i28;
import 'package:job_assistant_clean/features/companies/domain/usecases/get_company_usecase.dart'
    as _i256;
import 'package:job_assistant_clean/features/favorites/data/repositories/firebase_favorite_repository.dart'
    as _i920;
import 'package:job_assistant_clean/features/favorites/di/favorites_module.dart'
    as _i627;
import 'package:job_assistant_clean/features/favorites/domain/contracts/favorite_repository_contract.dart'
    as _i43;
import 'package:job_assistant_clean/features/favorites/domain/usecase/get_is_favorite_company_usecase.dart'
    as _i69;
import 'package:job_assistant_clean/features/favorites/domain/usecase/set_is_favorite_company_usecase.dart'
    as _i816;
import 'package:job_assistant_clean/features/profile/data/repositories/firebase_profile_repository.dart'
    as _i477;
import 'package:job_assistant_clean/features/profile/di/profile_module.dart'
    as _i386;
import 'package:job_assistant_clean/features/profile/domain/contracts/profile_repository.dart'
    as _i669;
import 'package:job_assistant_clean/features/profile/domain/usecase/get_profile_usecase.dart'
    as _i283;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final firebaseModule = _$FirebaseModule();
    final companiesModule = _$CompaniesModule(this);
    final favoritesModule = _$FavoritesModule(this);
    final authModule = _$AuthModule(this);
    final profileModule = _$ProfileModule(this);
    await gh.factoryAsync<_i982.FirebaseApp>(
      () => firebaseModule.firebaseApp,
      preResolve: true,
    );
    gh.singleton<_i1067.MobileAppRouter>(() => _i1067.MobileAppRouter());
    gh.singleton<_i652.CompanyRepositoryLocalMemory>(
      () => companiesModule.localCompanyRepository,
    );
    gh.lazySingleton<_i59.FirebaseAuth>(() => firebaseModule.firebaseAuth);
    gh.lazySingleton<_i974.FirebaseFirestore>(
      () => firebaseModule.firebaseFirestore,
    );
    gh.singleton<_i43.FavoriteRepository>(
      () => favoritesModule.firebaseFavoriteRepository,
    );
    gh.singleton<_i708.AuthRepository>(() => authModule.firebaseAuthRepository);
    gh.singleton<_i566.CompanyRepository>(
      () => companiesModule.firebaseCompanyRepository,
    );
    gh.singleton<_i669.ProfileRepository>(
      () => profileModule.firebaseProfileRepository,
    );
    gh.factory<_i254.IsSignedInUsecase>(() => authModule.isSignedInUsecase);
    gh.factory<_i605.SignInUsecase>(() => authModule.passwordSignInUsecase);
    gh.factory<_i697.SignOutUsecase>(() => authModule.signOutUsecase);
    gh.factory<_i283.GetProfileUsecase>(() => profileModule.getProfileUsecase);
    gh.factory<_i69.GetIsFavoriteCompanyUsecase>(
      () => favoritesModule.getIsFavoriteUsecase,
    );
    gh.factory<_i816.SetIsFavoriteCompanyUsecase>(
      () => favoritesModule.setIsFavoriteUsecase,
    );
    gh.factory<_i28.GetCompaniesUsecase>(
      () => companiesModule.getCompaniesUsecase,
    );
    gh.factory<_i256.GetCompanyUsecase>(
      () => companiesModule.getCompanyUsecase,
    );
    return this;
  }
}

class _$FirebaseModule extends _i321.FirebaseModule {}

class _$CompaniesModule extends _i635.CompaniesModule {
  _$CompaniesModule(this._getIt);

  final _i174.GetIt _getIt;

  @override
  _i652.CompanyRepositoryLocalMemory get localCompanyRepository =>
      _i652.CompanyRepositoryLocalMemory();

  @override
  _i659.FirebaseCompanyRepository get firebaseCompanyRepository =>
      _i659.FirebaseCompanyRepository(_getIt<_i974.FirebaseFirestore>());

  @override
  _i28.GetCompaniesUsecase get getCompaniesUsecase =>
      _i28.GetCompaniesUsecase(_getIt<_i566.CompanyRepository>());

  @override
  _i256.GetCompanyUsecase get getCompanyUsecase =>
      _i256.GetCompanyUsecase(_getIt<_i566.CompanyRepository>());
}

class _$FavoritesModule extends _i627.FavoritesModule {
  _$FavoritesModule(this._getIt);

  final _i174.GetIt _getIt;

  @override
  _i920.FirebaseFavoriteRepository get firebaseFavoriteRepository =>
      _i920.FirebaseFavoriteRepository(_getIt<_i974.FirebaseFirestore>());

  @override
  _i69.GetIsFavoriteCompanyUsecase get getIsFavoriteUsecase =>
      _i69.GetIsFavoriteCompanyUsecase(
        _getIt<_i43.FavoriteRepository>(),
        _getIt<_i669.ProfileRepository>(),
      );

  @override
  _i816.SetIsFavoriteCompanyUsecase get setIsFavoriteUsecase =>
      _i816.SetIsFavoriteCompanyUsecase(
        _getIt<_i43.FavoriteRepository>(),
        _getIt<_i669.ProfileRepository>(),
      );
}

class _$AuthModule extends _i64.AuthModule {
  _$AuthModule(this._getIt);

  final _i174.GetIt _getIt;

  @override
  _i742.FirebaseAuthRepository get firebaseAuthRepository =>
      _i742.FirebaseAuthRepository();

  @override
  _i254.IsSignedInUsecase get isSignedInUsecase =>
      _i254.IsSignedInUsecase(_getIt<_i708.AuthRepository>());

  @override
  _i605.SignInUsecase get passwordSignInUsecase =>
      _i605.SignInUsecase(_getIt<_i708.AuthRepository>());

  @override
  _i697.SignOutUsecase get signOutUsecase =>
      _i697.SignOutUsecase(_getIt<_i708.AuthRepository>());
}

class _$ProfileModule extends _i386.ProfileModule {
  _$ProfileModule(this._getIt);

  final _i174.GetIt _getIt;

  @override
  _i477.FirebaseProfileRepository get firebaseProfileRepository =>
      _i477.FirebaseProfileRepository(_getIt<_i974.FirebaseFirestore>());

  @override
  _i283.GetProfileUsecase get getProfileUsecase =>
      _i283.GetProfileUsecase(_getIt<_i669.ProfileRepository>());
}
