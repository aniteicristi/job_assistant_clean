import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:job_assistant_clean/app/mobile/di/di_config.dart';
import 'package:job_assistant_clean/core/auth/domain/usecases/is_signed_in_usecase.dart';
import 'package:job_assistant_clean/features/login/presentation/routing/login_route.dart';

mixin AuthGuardedMixin on GoRouteData {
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
