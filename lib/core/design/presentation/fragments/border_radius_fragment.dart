import 'package:flutter/material.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_border_radius.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_colors.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_sizes.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_text_styles.dart';

class BorderRadiusFragment extends StatelessWidget {
  BorderRadiusFragment({super.key});

  final Map<String, double> _borderRadius = {
    'none': AppBorderRadius.none,
    'xxs': AppBorderRadius.xxs,
    'xs': AppBorderRadius.xs,
    'sm': AppBorderRadius.sm,
    'md': AppBorderRadius.md,
    'lg': AppBorderRadius.lg,
    'xl': AppBorderRadius.xl,
    'xxl': AppBorderRadius.xxl,
    'x3l': AppBorderRadius.x3l,
    'x4l': AppBorderRadius.x4l,
    'full': AppBorderRadius.full,
  };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSizes.base,
        children: [
          Text('Border Radius', style: AppTextStyles.headlineMedium.bold),
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceEvenly,
              spacing: 16,
              runSpacing: 16,
              children: [
                for (final entry in _borderRadius.entries)
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: AppColors.gray,
                      borderRadius: BorderRadius.circular(entry.value),
                    ),
                    child: Center(
                      child: Text(
                        entry.key,
                        style: AppTextStyles.labelMedium.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
