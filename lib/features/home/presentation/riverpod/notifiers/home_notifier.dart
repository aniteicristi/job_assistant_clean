import 'package:job_assistant_clean/core/auth/di/auth_module.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_notifier.g.dart';

@riverpod
class HomeNotifier extends _$HomeNotifier {
  @override
  int build() {
    return 0;
  }

  void setIndex(int index) {
    state = index;
  }

  void logout() => ref.read(signOutUsecaseProvider).call();
}
