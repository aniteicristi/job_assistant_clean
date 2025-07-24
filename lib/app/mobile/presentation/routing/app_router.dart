import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MobileAppRouter {
  MobileAppRouter(this.routes, this.initialRoute)
    : router = GoRouter(
        routes: routes,
        initialLocation: initialRoute,
        navigatorKey: navigatorKey,
      );

  final List<RouteBase> routes;
  final String initialRoute;
  final GoRouter router;

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
}
