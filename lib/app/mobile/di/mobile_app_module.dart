import 'package:injectable/injectable.dart';
import 'package:job_assistant_clean/app/mobile/presentation/routing/app_router.dart';

@module
abstract class MobileAppModule {
  @singleton
  MobileAppRouter get mobileAppRouter;
}
