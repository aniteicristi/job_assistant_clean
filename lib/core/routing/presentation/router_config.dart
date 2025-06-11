import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:job_assistant_clean/core/routing/presentation/app_routes.dart';

@singleton
class AppRouterConfig {
  AppRouterConfig()
    : router = GoRouter(
        navigatorKey: navigatorKey,
        routes: appRoutes,
        initialLocation: SplashRoute().location,
      );

  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  GoRouter router;
}
