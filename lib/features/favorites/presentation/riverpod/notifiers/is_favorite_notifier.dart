import 'package:job_assistant_clean/features/companies/presentation/riverpod/providers/favorite_companies_provider.dart';
import 'package:job_assistant_clean/features/favorites/di/favorites_module.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'is_favorite_notifier.g.dart';

@riverpod
class IsFavoriteNotifier extends _$IsFavoriteNotifier {
  @override
  Future<bool> build(String companyId) async {
    return await ref.read(getIsFavoriteUsecaseProvider)(companyId);
  }

  Future<void> toggle() async {
    final favorite = await future;
    state = AsyncValue.data(!favorite);
    await ref.read(setIsFavoriteUsecaseProvider)(companyId, !favorite);
    ref.invalidate(favoriteCompaniesProvider);
  }
}
