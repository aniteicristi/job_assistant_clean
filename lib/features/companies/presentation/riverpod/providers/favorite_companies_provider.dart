import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:job_assistant_clean/core/shared/di/ref_inject.dart';
import 'package:job_assistant_clean/features/companies/domain/entities/company_entity.dart';
import 'package:job_assistant_clean/features/companies/domain/usecases/get_favorite_companies.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'favorite_companies_provider.g.dart';

@riverpod
Future<List<CompanyEntity>> favoriteCompanies(Ref ref) async {
  return ref.usecase<GetFavoriteCompaniesUsecase>()();
}
