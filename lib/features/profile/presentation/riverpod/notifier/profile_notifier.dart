import 'package:job_assistant_clean/app/mobile/presentation/routing/providers/router_provider.dart';
import 'package:job_assistant_clean/core/auth/domain/usecases/sign_out_usecase.dart';
import 'package:job_assistant_clean/core/shared/di/ref_inject.dart';
import 'package:job_assistant_clean/features/login/presentation/routing/login_route.dart';
import 'package:job_assistant_clean/features/profile/domain/entities/profile_entity.dart';
import 'package:job_assistant_clean/features/profile/domain/usecase/get_profile_usecase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'profile_notifier.g.dart';

@riverpod
class ProfileNotifier extends _$ProfileNotifier {
  @override
  Future<ProfileState> build() async {
    final (profile, error) = await ref.usecase<GetProfileUsecase>()();
    if (error != null) {
      throw error;
    }
    return ProfileState(profile: profile!);
  }

  Future<void> logout() async {
    ref.usecase<SignOutUsecase>()();
    ref.read(routerProvider).go(LoginRoute().location);
  }
}

class ProfileState {
  ProfileState({required this.profile});

  final ProfileEntity profile;
}
