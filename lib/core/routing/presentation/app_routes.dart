import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:job_assistant_clean/core/routing/presentation/components/auth_guarded_route_data.dart';
import 'package:job_assistant_clean/features/auth/presentation/pages/login_page.dart';
import 'package:job_assistant_clean/features/home/presentation/pages/home_scaffold_page.dart';
import 'package:job_assistant_clean/features/splash/presentation/pages/splash_page.dart';

part 'app_routes.g.dart';

final appRoutes = $appRoutes;

@TypedGoRoute<SplashRoute>(path: '/splash')
class SplashRoute extends GoRouteData with _$SplashRoute {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return NoTransitionPage(child: const SplashPage());
  }
}

@TypedGoRoute<LoginRoute>(path: '/login')
class LoginRoute extends GoRouteData with _$LoginRoute {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return NoTransitionPage(child: const LoginPage());
  }
}

@TypedGoRoute<HomeRoute>(path: '/')
class HomeRoute extends GoRouteData with AuthGuardedRouteData, _$HomeRoute {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return NoTransitionPage(child: const HomeScaffoldPage());
  }
}
