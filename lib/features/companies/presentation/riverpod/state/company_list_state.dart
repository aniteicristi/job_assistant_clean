// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartx/dartx.dart';
import 'package:job_assistant_clean/core/shared/domain/entities/page.dart';
import 'package:job_assistant_clean/features/companies/domain/entities/company_entity.dart';

class CompanyListState {
  List<CompanyEntity> get companies =>
      pages.map((page) => page.entities).flatten().toList();

  List<Page<CompanyEntity>> pages;

  CompanyListState({required this.pages});

  CompanyListState copyWith({List<Page<CompanyEntity>>? pages}) {
    return CompanyListState(pages: pages ?? this.pages);
  }

  bool get hasAllPages => pages.lastOrNull?.meta.hasAllPages ?? true;
}
