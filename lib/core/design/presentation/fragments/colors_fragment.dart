import 'package:flutter/material.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_colors.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_sizes.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_text_styles.dart';

class ColorsFragment extends StatelessWidget {
  ColorsFragment({super.key});

  final Map<String, List<(String, Color)>> _colors = {
    'White/Black': [('White', AppColors.white), ('Black', AppColors.black)],
    'Gray': [
      ('100', AppColors.gray100),
      ('200', AppColors.gray200),
      ('300', AppColors.gray300),
      ('400', AppColors.gray400),
      ('base', AppColors.gray),
      ('600', AppColors.gray600),
      ('700', AppColors.gray700),
      ('800', AppColors.gray800),
      ('900', AppColors.gray900),
    ],
    'Brand': [
      ('100', AppColors.brand100),
      ('200', AppColors.brand200),
      ('300', AppColors.brand300),
      ('400', AppColors.brand400),
      ('base', AppColors.brand),
      ('600', AppColors.brand600),
      ('700', AppColors.brand700),
      ('800', AppColors.brand800),
      ('900', AppColors.brand900),
    ],
    'Error': [
      ('200', AppColors.error200),
      ('base', AppColors.error),
      ('800', AppColors.error800),
    ],
    'Warning': [
      ('50', AppColors.warning50),
      ('200', AppColors.warning200),
      ('base', AppColors.warning),
      ('700', AppColors.warning700),
      ('800', AppColors.warning800),
    ],
    'Success': [
      ('200', AppColors.success200),
      ('base', AppColors.success),
      ('800', AppColors.success800),
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.base),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        spacing: AppSizes.base,
        children: [
          Text('Colors', style: AppTextStyles.headlineMedium.bold),
          const Divider(),
          for (final entry in _colors.entries) ...[
            Text(entry.key, style: AppTextStyles.bodyLarge.bold),
            SizedBox(
              height: 60,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (label, color) in entry.value)
                    Flexible(
                      child: Container(
                        height: 60,
                        color: color,
                        alignment: Alignment.center,
                        child: Text(
                          label,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: color.computeLuminance() > 0.5
                                ? AppColors.black
                                : AppColors.white,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
