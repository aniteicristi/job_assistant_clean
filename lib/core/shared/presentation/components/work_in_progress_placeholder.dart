import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_assets.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_sizes.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_text_styles.dart';

class WorkInProgressPlaceholder extends StatelessWidget {
  const WorkInProgressPlaceholder({super.key, this.message});
  final String? message;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      spacing: AppSizes.md,
      children: [
        SvgPicture.asset(AppAssets.underConstruction, width: 150, height: 150),
        Text('WORK IN PROGRESS', style: AppTextStyles.headlineLarge.bold),
        if (message != null) Text(message!, style: AppTextStyles.bodyMedium),
      ],
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('message', message));
  }
}
