import 'package:job_assistant_clean/features/companies/di/companies_module.dart';
import 'package:job_assistant_clean/features/companies/presentation/riverpod/state/company_list_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'companies_list_notifier.g.dart';

@riverpod
class CompanyListNotifier extends _$CompanyListNotifier {
  @override
  Future<CompanyListState> build() async {
    final (result, error) = await ref.read(getCompaniesUsecaseProvider)();
    if (error != null) {
      throw error;
    }
    return CompanyListState(pages: [result!]);
  }

  Future<void> nextPage() async {
    final currentState = await future;
    final (result, error) = await ref.read(getCompaniesUsecaseProvider)(
      currentState.pages.lastOrNull?.meta,
    );

    if (error != null) {
      return;
    }

    state = AsyncData(
      currentState.copyWith(pages: [...currentState.pages, result!]),
    );
  }
}
