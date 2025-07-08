import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:job_assistant_clean/app/mobile/di/di_config.dart';
import 'package:job_assistant_clean/app/mobile/presentation/routing/app_router.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_colors.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp.router(
        routerConfig: getIt<MobileAppRouter>().router,
        theme: ThemeData(
          colorScheme: ColorScheme.light(primary: AppColors.brand),
        ),
      ),
    );
  }
}
