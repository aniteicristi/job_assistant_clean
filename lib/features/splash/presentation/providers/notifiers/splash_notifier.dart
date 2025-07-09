import 'package:job_assistant_clean/core/auth/domain/usecases/get_auth_status_usecase.dart';
import 'package:job_assistant_clean/core/shared/di/ref_inject.dart';
import 'package:job_assistant_clean/features/splash/presentation/providers/state/splash_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'splash_notifier.g.dart';

@riverpod
class SplashNotifier extends _$SplashNotifier {
  @override
  Future<SplashState> build() async {
    final status = ref.usecase<GetAuthStatusUsecase>()();
    await Future.delayed(const Duration(seconds: 2));

    if (status.isAuthenticated) {
      return const SplashAuthenticatedState();
    } else {
      return const SplashUnauthenticatedState();
    }
  }
}
