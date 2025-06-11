import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_colors.dart';
import 'package:job_assistant_clean/core/routing/presentation/router_config.dart';
import 'package:job_assistant_clean/core/di/di_config.dart';

class App extends StatelessWidget {
  App({super.key}) : routerConfig = getIt.get();

  final AppRouterConfig routerConfig;

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp.router(
        routerConfig: routerConfig.router,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.brand,
            dynamicSchemeVariant: DynamicSchemeVariant.vibrant,
          ),
          useMaterial3: true,
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(
      DiagnosticsProperty<AppRouterConfig>('routerConfig', routerConfig),
    );
  }
}
