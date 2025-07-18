import 'dart:math';

import 'package:dartx/dartx.dart';
import 'package:job_assistant_clean/core/shared/data/models/local_page_metadata_model.dart';
import 'package:job_assistant_clean/core/shared/domain/entities/page.dart';
import 'package:job_assistant_clean/core/shared/domain/entities/result.dart';
import 'package:job_assistant_clean/features/companies/data/models/company_model.dart';
import 'package:job_assistant_clean/features/companies/domain/contracts/company_repository.dart';
import 'package:job_assistant_clean/features/companies/domain/entities/company_entity.dart';

class CompanyRepositoryLocalMemory extends CompanyRepository {
  @override
  Future<GetCompaniesPageResult> getCompaniesPage(
    covariant LocalPageMetadataModel? paginationMetadata,
  ) async {
    await 1.seconds.delay;

    final pageMeta =
        paginationMetadata?.next() ?? LocalPageMetadataModel.first(10);

    final List<CompanyEntity> companies = switch (pageMeta.page) {
      0 => _companies,
      1 =>
        _companiesPageTwo
            .map((company) => CompanyModel.fromJson(company).toEntity())
            .toList(),
      _ => [],
    };

    return success(Page(entities: companies, meta: pageMeta));
  }

  @override
  Future<GetCompanyByIdResult> getCompanyById(String id) async {
    final model = _companies.firstOrNullWhere((company) => company.id == id);
    return success(model);
  }

  final List<CompanyEntity> _companies = [
    for (final _ in List.generate(10, (i) => i))
      {
        'id': Random().nextInt(1000000).toString(),
        'name': 'Rebeldot',
        'address': 'Some address',
        'email': 'getintouch@rebeldot.com',
        'website': 'https://www.rebeldot.com/',
        'size': '10 - 50',
        'logo_url':
            'https://media.licdn.com/dms/image/v2/D4D0BAQEFS7k0KgP-EA/company-logo_200_200/company-logo_200_200/0/1682504005182/therebeldot_logo?e=2147483647&v=beta&t=tzY9rrAtSjOpiAgeJVAF9MdRE6ZyjBwsxcynWWr2m9o',
      },
  ].map((company) => CompanyModel.fromJson(company).toEntity()).toList();
  final List<Map<String, dynamic>> _companiesPageTwo = [
    for (final _ in List.generate(10, (i) => i))
      {
        'id': Random().nextInt(1000000).toString(),
        'name': 'Techquarter',
        'address': 'Some address',
        'email': 'someemail@techquarter.io',
        'website': 'https://techquarter.io',
        'size': '50 - 200',
        'logo_url':
            'https://avatars.githubusercontent.com/u/27358666?s=200&v=4',
        'careers_page_hyperlink': 'https://techquarter.io/careers/',
        'logo_dark': true,
      },
  ];

  @override
  Future<GetCompaniesByIdsResult> getCompaniesByIds(List<String> ids) async {
    final companies = _companies
        .where((company) => ids.contains(company.id))
        .toList();
    return success(companies);
  }
}
