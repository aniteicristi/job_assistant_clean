import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:job_assistant_clean/app/mobile/presentation/routing/app_router.dart';
import 'package:job_assistant_clean/features/home/presentation/routing/home_route.dart';
import 'package:job_assistant_clean/features/login/presentation/routing/login_route.dart';
import 'package:job_assistant_clean/features/splash/presentation/routing/splash_route.dart';

@module
abstract class MobileAppModule {
  @singleton
  MobileAppRouter get mobileAppRouter;

  @singleton
  List<RouteBase> get routes => [$splashRoute, $loginRoute, $homeRoute];

  @singleton
  String get initialRoute => SplashRoute().location;
}
