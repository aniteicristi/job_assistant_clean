import 'package:job_assistant_clean/core/auth/di/auth_module.dart';
import 'package:job_assistant_clean/features/splash/presentation/providers/state/splash_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'splash_notifier.g.dart';

@riverpod
class SplashNotifier extends _$SplashNotifier {
  @override
  Future<SplashState> build() async {
    final status = ref.read(getAuthStatusUsecaseProvider)();
    await Future.delayed(const Duration(seconds: 2));

    if (status.isAuthenticated) {
      return const SplashAuthenticatedState();
    } else {
      return const SplashUnauthenticatedState();
    }
  }
}
