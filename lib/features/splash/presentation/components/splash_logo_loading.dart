part of '../pages/splash_page.dart';

class _SplashLogoLoading extends StatelessWidget {
  const _SplashLogoLoading();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: AppSizes.md,
        children: [
          Icon(Icons.work_outline, size: AppSizes.xl),
          Text('Job Assistant', style: AppTextStyles.titleLarge),
          CircularProgressIndicator(),
        ],
      ),
    );
  }
}
