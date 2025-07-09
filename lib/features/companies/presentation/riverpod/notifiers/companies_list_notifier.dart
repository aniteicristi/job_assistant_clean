import 'package:job_assistant_clean/core/shared/di/ref_inject.dart';
import 'package:job_assistant_clean/features/companies/domain/usecases/get_companies_usecase.dart';
import 'package:job_assistant_clean/features/companies/presentation/riverpod/state/company_list_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'companies_list_notifier.g.dart';

@riverpod
class CompanyListNotifier extends _$CompanyListNotifier {
  @override
  Future<CompanyListState> build() async {
    final (result, error) = await ref.usecase<GetCompaniesUsecase>()();
    if (error != null) {
      throw error;
    }
    final (companies, pageMeta) = result!;
    return CompanyListState(companies: companies, pageMeta: pageMeta);
  }

  Future<void> nextPage() async {
    final currentState = await future;
    final (result, error) = await ref.usecase<GetCompaniesUsecase>()(
      currentState.pageMeta,
    );

    if (error != null) {
      return;
    }

    final (companies, pageMeta) = result!;

    state = AsyncData(
      currentState.copyWith(
        companies: [...currentState.companies, ...companies],
        pageMeta: pageMeta,
      ),
    );
  }
}
