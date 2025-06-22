import 'package:flutter/material.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_colors.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_sizes.dart';
import 'package:job_assistant_clean/core/shared/domain/errors/app_error.dart';

class ErrorFragment extends StatelessWidget {
  const ErrorFragment({super.key, this.onRefresh, this.error});

  final VoidCallback? onRefresh;
  final AppError? error;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      spacing: AppSizes.md,
      children: [
        const Icon(
          Icons.error_outline,
          size: AppSizes.xxl,
          color: AppColors.gray400,
        ),
        Text(
          error?.message ?? 'There was an error',
          style: Theme.of(context).textTheme.displayMedium,
        ),
        if (onRefresh != null)
          TextButton(onPressed: onRefresh, child: const Text('Retry')),
      ],
    );
  }
}
