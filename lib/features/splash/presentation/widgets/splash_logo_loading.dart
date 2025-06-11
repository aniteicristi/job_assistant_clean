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
          Icon(
            Icons.school,
            size: AppSizes.xl,
          ),
          Text(
            'Tutoring App',
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: AppSizes.lg,
            ),
          ),
          CircularProgressIndicator(),
        ],
      ),
    );
  }
}
