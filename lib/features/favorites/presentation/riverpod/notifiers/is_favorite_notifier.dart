import 'package:job_assistant_clean/core/shared/di/ref_inject.dart';
import 'package:job_assistant_clean/features/companies/presentation/riverpod/providers/favorite_companies_provider.dart';
import 'package:job_assistant_clean/features/favorites/domain/usecase/get_is_favorite_company_usecase.dart';
import 'package:job_assistant_clean/features/favorites/domain/usecase/set_is_favorite_company_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'is_favorite_notifier.g.dart';

@riverpod
class IsFavoriteNotifier extends _$IsFavoriteNotifier {
  @override
  Future<bool> build(String companyId) async {
    return await ref.usecase<GetIsFavoriteCompanyUsecase>()(companyId);
  }

  Future<void> toggle() async {
    final favorite = await future;
    state = AsyncValue.data(!favorite);
    await ref.usecase<SetIsFavoriteCompanyUsecase>()(companyId, !favorite);
    ref.invalidate(favoriteCompaniesProvider);
  }
}
