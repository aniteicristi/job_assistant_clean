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
import 'package:job_assistant_clean/core/routing/presentation/router_config.dart'
    as _i216;
import 'package:job_assistant_clean/features/auth/data/repositories/firebase_auth_repository.dart'
    as _i413;
import 'package:job_assistant_clean/features/auth/domain/contracts/auth_repository.dart'
    as _i546;
import 'package:job_assistant_clean/features/auth/domain/usecases/is_signed_in_usecase.dart'
    as _i1045;
import 'package:job_assistant_clean/features/auth/domain/usecases/login_usecase.dart'
    as _i559;
import 'package:job_assistant_clean/features/auth/domain/usecases/sign_out_usecase.dart'
    as _i123;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.singleton<_i216.AppRouterConfig>(() => _i216.AppRouterConfig());
    gh.singleton<_i546.AuthRepository>(() => _i413.FirebaseAuthRepository());
    gh.factory<_i559.SignInUsecase>(
      () => _i559.SignInUsecase(gh<_i546.AuthRepository>()),
    );
    gh.factory<_i123.SignOutUsecase>(
      () => _i123.SignOutUsecase(gh<_i546.AuthRepository>()),
    );
    gh.factory<_i1045.IsSignedInUsecase>(
      () => _i1045.IsSignedInUsecase(gh<_i546.AuthRepository>()),
    );
    return this;
  }
}
