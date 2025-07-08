import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_sizes.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_text_styles.dart';
import 'package:job_assistant_clean/features/companies/presentation/routes/companies_route.dart';
import 'package:job_assistant_clean/features/login/presentation/routing/login_route.dart';
import 'package:job_assistant_clean/features/splash/presentation/providers/notifiers/splash_notifier.dart';
import 'package:job_assistant_clean/features/splash/presentation/providers/state/splash_state.dart';

part '../components/splash_logo_loading.dart';

class SplashPage extends ConsumerWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(splashNotifierProvider, (previous, next) {
      if (next is AsyncData) {
        if (next.value case SplashAuthenticatedState()) {
          CompaniesRoute().go(context);
        } else {
          LoginRoute().go(context);
        }
      }
    });
    return Scaffold(body: const _SplashLogoLoading());
  }
}
