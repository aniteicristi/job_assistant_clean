import 'package:job_assistant_clean/core/auth/di/auth_module.dart';
import 'package:job_assistant_clean/features/login/presentation/riverpod/states/login_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_notifier.g.dart';

@riverpod
class LoginNotifier extends _$LoginNotifier {
  @override
  Future<LoginState> build() async => const LoginState();

  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();

    final (_, error) = await ref.read(passwordSignInUsecaseProvider)(
      email,
      password,
    );

    if (error != null) {
      state = AsyncValue.error(error, StackTrace.current);
    } else {
      state = AsyncValue.data(const LoginState());
    }
  }
}
