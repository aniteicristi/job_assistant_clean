import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:job_assistant_clean/core/auth/di/auth_module.dart';
import 'package:job_assistant_clean/core/firebase/di/firebase_module.dart';
import 'package:job_assistant_clean/features/companies/data/repositories/firebase_company_repository.dart';
import 'package:job_assistant_clean/features/companies/domain/contracts/company_repository.dart';
import 'package:job_assistant_clean/features/companies/domain/usecases/get_companies_usecase.dart';
import 'package:job_assistant_clean/features/companies/domain/usecases/get_company_usecase.dart';
import 'package:job_assistant_clean/features/companies/domain/usecases/get_favorite_companies.dart';
import 'package:job_assistant_clean/features/favorites/di/favorites_module.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'companies_module.g.dart';

@Riverpod(keepAlive: true)
CompanyRepository companyRepository(Ref ref) {
  return FirebaseCompanyRepository(ref.read(firebaseFirestoreProvider));
}

@riverpod
GetCompaniesUsecase getCompaniesUsecase(Ref ref) {
  return GetCompaniesUsecase(ref.read(companyRepositoryProvider));
}

@riverpod
GetCompanyUsecase getCompanyUsecase(Ref ref) {
  return GetCompanyUsecase(ref.read(companyRepositoryProvider));
}

@riverpod
GetFavoriteCompaniesUsecase getFavoriteCompaniesUsecase(Ref ref) {
  return GetFavoriteCompaniesUsecase(
    ref.read(favoriteRepositoryProvider),
    ref.read(authRepositoryProvider),
    ref.read(companyRepositoryProvider),
  );
}
