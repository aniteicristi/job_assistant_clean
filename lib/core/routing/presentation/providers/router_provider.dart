import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:job_assistant_clean/features/home/presentation/routes/home_route.dart';
import 'package:job_assistant_clean/features/login/presentation/routes/login_route.dart';
import 'package:job_assistant_clean/features/splash/presentation/routing/splash_route.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router_provider.g.dart';

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  return GoRouter(
    navigatorKey: navigatorKey,
    routes: [$splashRoute, $loginRoute, $homeRoute],
    initialLocation: SplashRoute().location,
  );
}

/// Global navigator key that can be used throughout the app
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
