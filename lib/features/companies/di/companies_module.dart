import 'package:injectable/injectable.dart';
import 'package:job_assistant_clean/features/companies/data/repositories/firebase_company_repository.dart';
import 'package:job_assistant_clean/features/companies/data/repositories/local_company_repository.dart';
import 'package:job_assistant_clean/features/companies/domain/contracts/company_repository.dart';
import 'package:job_assistant_clean/features/companies/domain/usecases/get_companies_usecase.dart';
import 'package:job_assistant_clean/features/companies/domain/usecases/get_company_usecase.dart';
import 'package:job_assistant_clean/features/companies/domain/usecases/get_favorite_companies.dart';

@module
abstract class CompaniesModule {
  @injectable
  GetCompaniesUsecase get getCompaniesUsecase;

  @injectable
  GetCompanyUsecase get getCompanyUsecase;

  @injectable
  GetFavoriteCompaniesUsecase get getFavoriteCompaniesUsecase;

  @Singleton(as: CompanyRepository)
  FirebaseCompanyRepository get firebaseCompanyRepository;

  @Singleton()
  CompanyRepositoryLocalMemory get localCompanyRepository;
}
