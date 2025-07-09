import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:job_assistant_clean/app/mobile/di/di_config.dart';
import 'package:job_assistant_clean/core/auth/domain/usecases/get_auth_status_usecase.dart';
import 'package:job_assistant_clean/features/login/presentation/routing/login_route.dart';

mixin AuthGuardedMixin on GoRouteData {
  @override
  FutureOr<String?> redirect(BuildContext context, GoRouterState state) {
    final status = getIt<GetAuthStatusUsecase>()();

    if (status.isAuthenticated) {
      return super.redirect(context, state);
    } else {
      return LoginRoute().location;
    }
  }
}
