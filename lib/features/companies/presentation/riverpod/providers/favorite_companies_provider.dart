import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:job_assistant_clean/features/companies/di/companies_module.dart';
import 'package:job_assistant_clean/features/companies/domain/entities/company_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'favorite_companies_provider.g.dart';

@riverpod
Future<List<CompanyEntity>> favoriteCompanies(Ref ref) async {
  return ref.read(getFavoriteCompaniesUsecaseProvider)();
}
