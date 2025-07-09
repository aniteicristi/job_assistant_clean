import 'package:job_assistant_clean/core/auth/domain/usecases/sign_out_usecase.dart';
import 'package:job_assistant_clean/core/shared/di/ref_inject.dart';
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

  void logout() => ref.usecase<SignOutUsecase>().call();
}
