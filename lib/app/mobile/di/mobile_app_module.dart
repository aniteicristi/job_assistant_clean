import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:job_assistant_clean/app/mobile/presentation/routing/app_router.dart';
import 'package:job_assistant_clean/core/firebase/di/firebase_module.dart';
import 'package:job_assistant_clean/features/home/presentation/routing/home_route.dart';
import 'package:job_assistant_clean/features/login/presentation/routing/login_route.dart';
import 'package:job_assistant_clean/features/splash/presentation/routing/splash_route.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'mobile_app_module.g.dart';

@riverpod
Future<void> init(Ref ref) async {
  await ref.read(firebaseAppProvider.future);
}

@Riverpod(keepAlive: true)
MobileAppRouter mobileAppRouter(Ref ref) {
  return MobileAppRouter(
    ref.read(routesProvider),
    ref.read(initialRouteProvider),
  );
}

@riverpod
String initialRoute(Ref ref) {
  return SplashRoute().location;
}

@riverpod
List<RouteBase> routes(Ref ref) {
  return [$splashRoute, $loginRoute, $homeRoute];
}
