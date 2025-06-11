import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_sizes.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_text_styles.dart';

class TypographyFragment extends StatefulWidget {
  const TypographyFragment({super.key});

  @override
  State<TypographyFragment> createState() => _TypographyFragmentState();
}

class _TypographyFragmentState extends State<TypographyFragment> {
  String selectedValue = 'Normal';

  final Map<String, TextStyle> _styles = {
    'Display Large': AppTextStyles.displayLarge,
    'Display Medium': AppTextStyles.displayMedium,
    'Display Small': AppTextStyles.displaySmall,
    'Headline Large': AppTextStyles.headlineLarge,
    'Headline Medium': AppTextStyles.headlineMedium,
    'Headline Small': AppTextStyles.headlineSmall,
    'Body Large': AppTextStyles.bodyLarge,
    'Body Medium': AppTextStyles.bodyMedium,
    'Body Small': AppTextStyles.bodySmall,
    'Label Large': AppTextStyles.labelLarge,
    'Label Medium': AppTextStyles.labelMedium,
    'Label Small': AppTextStyles.labelSmall,
  };

  TextStyle applyModifier(TextStyle style) => switch (selectedValue) {
    'Bold' => style.bold,
    'Semi Bold' => style.semiBold,
    _ => style,
  };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.base),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSizes.base,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Typography', style: AppTextStyles.headlineMedium.bold),
              DropdownButton<String>(
                underline: const SizedBox(),
                onChanged: (value) {
                  if (value == null) {
                    return;
                  }
                  setState(() {
                    selectedValue = value;
                  });
                },
                items: const [
                  DropdownMenuItem(value: 'Normal', child: Text('Normal')),
                  DropdownMenuItem(value: 'Bold', child: Text('Bold')),
                  DropdownMenuItem(
                    value: 'Semi Bold',
                    child: Text('Semi Bold'),
                  ),
                ],
                value: selectedValue,
              ),
            ],
          ),
          const Divider(),
          for (final style in _styles.entries)
            Text(style.key, style: applyModifier(style.value)),
        ],
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('selectedValue', selectedValue));
  }
}
