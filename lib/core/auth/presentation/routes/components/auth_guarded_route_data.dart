import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:job_assistant_clean/core/auth/di/auth_module.dart';
import 'package:job_assistant_clean/features/login/presentation/routing/login_route.dart';

mixin AuthGuardedMixin on GoRouteData {
  @override
  FutureOr<String?> redirect(BuildContext context, GoRouterState state) {
    final status = ProviderScope.containerOf(
      context,
    ).read(getAuthStatusUsecaseProvider)();

    if (status.isAuthenticated) {
      return super.redirect(context, state);
    } else {
      return LoginRoute().location;
    }
  }
}
