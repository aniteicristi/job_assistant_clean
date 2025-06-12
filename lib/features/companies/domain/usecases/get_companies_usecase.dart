import 'package:injectable/injectable.dart';
import 'package:job_assistant_clean/core/shared/domain/entities/pagination_metadata_entity.dart';
import 'package:job_assistant_clean/features/companies/domain/contracts/company_repository.dart';

@injectable
class GetCompaniesUsecase {
  GetCompaniesUsecase(this._repository);

  final CompanyRepository _repository;

  Future<GetCompaniesPageResult> call([
    PageMetadataEntity? paginationMetadata,
  ]) async => _repository.getCompaniesPage(paginationMetadata);
}
