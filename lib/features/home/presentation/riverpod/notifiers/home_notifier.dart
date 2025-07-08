import 'package:job_assistant_clean/app/mobile/di/di_config.dart';
import 'package:job_assistant_clean/core/auth/domain/usecases/sign_out_usecase.dart';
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

  void logout() {
    getIt<SignOutUsecase>().call();
  }
}
