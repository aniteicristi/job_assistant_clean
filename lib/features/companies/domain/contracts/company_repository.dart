import 'package:job_assistant_clean/core/shared/domain/entities/page.dart';
import 'package:job_assistant_clean/core/shared/domain/entities/pagination_metadata_entity.dart';
import 'package:job_assistant_clean/core/shared/domain/entities/result.dart';
import 'package:job_assistant_clean/core/shared/domain/errors/app_error.dart';
import 'package:job_assistant_clean/core/shared/domain/contracts/repository_interface.dart';
import 'package:job_assistant_clean/features/companies/domain/entities/company_entity.dart';

typedef GetCompaniesPageResult = Result<Page<CompanyEntity>, AppError>;

typedef GetCompanyByIdResult = Result<CompanyEntity, AppError>;

typedef GetCompaniesByIdsResult = Result<List<CompanyEntity>, AppError>;

abstract class CompanyRepository implements Repository {
  Future<GetCompaniesPageResult> getCompaniesPage(
    PageMetadataEntity? paginationMetadata,
  );

  Future<GetCompanyByIdResult> getCompanyById(String id);

  Future<GetCompaniesByIdsResult> getCompaniesByIds(List<String> ids);
}
