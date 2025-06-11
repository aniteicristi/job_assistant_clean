import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:job_assistant_clean/core/di/di_config.dart';
import 'package:job_assistant_clean/core/routing/presentation/app_routes.dart';
import 'package:job_assistant_clean/features/auth/domain/usecases/is_signed_in_usecase.dart';

mixin AuthGuardedRouteData on GoRouteData {
  @override
  FutureOr<String?> redirect(BuildContext context, GoRouterState state) {
    final isLoggedIn = getIt<IsSignedInUsecase>().call();

    if (isLoggedIn) {
      return super.redirect(context, state);
    } else {
      return LoginRoute().location;
    }
  }
}
