// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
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
import 'package:job_assistant_clean/features/companies/domain/usecases/get_is_favorite.dart'
    as _i551;
import 'package:job_assistant_clean/features/profile/data/repositories/firebase_favorite_repository.dart'
    as _i1050;
import 'package:job_assistant_clean/features/profile/data/repositories/firebase_profile_repository.dart'
    as _i477;
import 'package:job_assistant_clean/features/profile/di/profile_module.dart'
    as _i386;
import 'package:job_assistant_clean/features/profile/domain/contracts/favorite_repository.dart'
    as _i697;
import 'package:job_assistant_clean/features/profile/domain/contracts/profile_repository.dart'
    as _i669;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final companiesModule = _$CompaniesModule(this);
    final profileModule = _$ProfileModule();
    final authModule = _$AuthModule(this);
    gh.singleton<_i652.CompanyRepositoryLocalMemory>(
      () => companiesModule.localCompanyRepository,
    );
    gh.singleton<_i697.FavoriteRepository>(
      () => profileModule.firebaseFavoriteRepository,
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
    gh.factory<_i551.GetIsFavoriteUsecase>(
      () => companiesModule.getIsFavoriteUsecase,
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

class _$CompaniesModule extends _i635.CompaniesModule {
  _$CompaniesModule(this._getIt);

  final _i174.GetIt _getIt;

  @override
  _i652.CompanyRepositoryLocalMemory get localCompanyRepository =>
      _i652.CompanyRepositoryLocalMemory();

  @override
  _i659.FirebaseCompanyRepository get firebaseCompanyRepository =>
      _i659.FirebaseCompanyRepository();

  @override
  _i551.GetIsFavoriteUsecase get getIsFavoriteUsecase =>
      _i551.GetIsFavoriteUsecase(
        _getIt<_i697.FavoriteRepository>(),
        _getIt<_i669.ProfileRepository>(),
      );

  @override
  _i28.GetCompaniesUsecase get getCompaniesUsecase =>
      _i28.GetCompaniesUsecase(_getIt<_i566.CompanyRepository>());

  @override
  _i256.GetCompanyUsecase get getCompanyUsecase =>
      _i256.GetCompanyUsecase(_getIt<_i566.CompanyRepository>());
}

class _$ProfileModule extends _i386.ProfileModule {
  @override
  _i1050.FirebaseFavoriteRepository get firebaseFavoriteRepository =>
      _i1050.FirebaseFavoriteRepository();

  @override
  _i477.FirebaseProfileRepository get firebaseProfileRepository =>
      _i477.FirebaseProfileRepository();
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
