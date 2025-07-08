import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:job_assistant_clean/features/home/presentation/routing/home_route.dart';
import 'package:job_assistant_clean/features/login/presentation/routing/login_route.dart';
import 'package:job_assistant_clean/features/splash/presentation/routing/splash_route.dart';
import 'package:injectable/injectable.dart';

@Singleton()
class MobileAppRouter {
  final GoRouter router = GoRouter(
    routes: [$splashRoute, $loginRoute, $homeRoute],
    initialLocation: SplashRoute().location,
    navigatorKey: navigatorKey,
  );

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
}
