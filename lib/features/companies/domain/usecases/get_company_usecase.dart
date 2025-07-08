import 'package:job_assistant_clean/features/companies/domain/contracts/company_repository.dart';

class GetCompanyUsecase {
  GetCompanyUsecase(this._repository);

  final CompanyRepository _repository;

  Future<GetCompanyByIdResult> call(String id) async =>
      _repository.getCompanyById(id);
}
