import 'package:job_assistant_clean/app/mobile/di/di_config.dart';
import 'package:job_assistant_clean/features/favorites/domain/usecase/get_is_favorite_company_usecase.dart';
import 'package:job_assistant_clean/features/favorites/domain/usecase/set_is_favorite_company_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'is_favorite_notifier.g.dart';

@riverpod
class IsFavoriteNotifier extends _$IsFavoriteNotifier {
  @override
  Future<bool> build(String companyId) async {
    return await getIt<GetIsFavoriteCompanyUsecase>().call(companyId);
  }

  Future<void> toggle() async {
    final favorite = await future;
    state = AsyncValue.data(!favorite);
    await getIt<SetIsFavoriteCompanyUsecase>().call(companyId, !favorite);
  }
}
