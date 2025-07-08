import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:job_assistant_clean/core/auth/presentation/routes/components/auth_guarded_route_data.dart';
import 'package:job_assistant_clean/features/profile/presentation/pages/profile_page.dart';

part 'profile_route.g.dart';

@TypedGoRoute<ProfileRoute>(path: '/profile', name: 'profile')
class ProfileRoute extends GoRouteData with AuthGuardedMixin, _$ProfileRoute {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return NoTransitionPage(child: const ProfilePage());
  }
}
