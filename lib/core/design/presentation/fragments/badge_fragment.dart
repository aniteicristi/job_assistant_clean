import 'package:flutter/material.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_sizes.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_text_styles.dart';

class BadgeFragment extends StatelessWidget {
  const BadgeFragment({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.base),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        spacing: AppSizes.base,
        children: [
          Text('Badges', style: AppTextStyles.headlineMedium.bold),
          const Row(),
        ],
      ),
    );
  }
}
