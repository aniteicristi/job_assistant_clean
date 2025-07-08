import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:job_assistant_clean/app/mobile/di/di_config.dart';
import 'package:job_assistant_clean/app/mobile/presentation/routing/app_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router_provider.g.dart';

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) => getIt<MobileAppRouter>().router;
