// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:job_assistant_clean/core/shared/domain/entities/pagination_metadata_entity.dart';
import 'package:job_assistant_clean/features/companies/domain/entities/company_entity.dart';

class CompanyListState {
  List<CompanyEntity> companies;
  PageMetadataEntity pageMeta;

  CompanyListState({required this.companies, required this.pageMeta});

  CompanyListState copyWith({
    List<CompanyEntity>? companies,
    PageMetadataEntity? pageMeta,
  }) {
    return CompanyListState(
      companies: companies ?? this.companies,
      pageMeta: pageMeta ?? this.pageMeta,
    );
  }
}
