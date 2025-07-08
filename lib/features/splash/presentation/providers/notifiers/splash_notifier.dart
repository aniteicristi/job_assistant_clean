import 'package:job_assistant_clean/app/mobile/di/di_config.dart';
import 'package:job_assistant_clean/core/auth/domain/usecases/is_signed_in_usecase.dart';
import 'package:job_assistant_clean/features/splash/presentation/providers/state/splash_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'splash_notifier.g.dart';

@riverpod
class SplashNotifier extends _$SplashNotifier {
  @override
  Future<SplashState> build() async {
    final isSignedIn = getIt<IsSignedInUsecase>().call();
    await Future.delayed(const Duration(seconds: 2));

    if (isSignedIn) {
      return const SplashAuthenticatedState();
    } else {
      return const SplashUnauthenticatedState();
    }
  }
}
