// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_border_radius.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_colors.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_sizes.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_text_styles.dart';

class AppBadge extends StatelessWidget {
  const AppBadge({
    required this.backgroundColor,
    required this.borderColor,
    required this.textColor,
    this.label,
    this.labelText = '',
    this.leading,
    this.trailing,
    this.onTap,
    this.onTrailingTap,
    this.onLeadingTap,
    this.labelFontSize,
    super.key,
  });

  static BadgeBuilder get factory => BadgeBuilder.base();

  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;
  final String? labelText;
  final double? labelFontSize;

  final Widget? label;
  final Widget? leading;
  final Widget? trailing;

  final void Function()? onTap;
  final void Function()? onTrailingTap;
  final void Function()? onLeadingTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppBorderRadius.full),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.xs,
          vertical: AppSizes.xxs,
        ),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(AppBorderRadius.full),
          border: Border.all(color: borderColor),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leading != null) InkWell(onTap: onLeadingTap, child: leading),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.xs),
              child:
                  label ??
                  Text(
                    labelText!,
                    style: TextStyle(color: textColor, fontSize: labelFontSize),
                  ),
            ),
            if (trailing != null)
              InkWell(onTap: onTrailingTap, child: trailing),
          ],
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(ColorProperty('backgroundColor', backgroundColor))
      ..add(ColorProperty('borderColor', borderColor))
      ..add(ColorProperty('textColor', textColor))
      ..add(StringProperty('labelText', labelText))
      ..add(
        ObjectFlagProperty<void Function()>.has('onLeadingTap', onLeadingTap),
      )
      ..add(
        ObjectFlagProperty<void Function()>.has('onTrailingTap', onTrailingTap),
      )
      ..add(ObjectFlagProperty<void Function()>.has('onTap', onTap))
      ..add(DoubleProperty('labelFontSize', labelFontSize));
  }
}

class BadgeBuilder {
  final Color _backgroundColor;
  final Color _borderColor;
  final Color _textColor;
  final double _labelFontSize;

  BadgeBuilder({
    required Color backgroundColor,
    required Color borderColor,
    required Color textColor,
    required double labelFontSize,
  }) : _labelFontSize = labelFontSize,
       _textColor = textColor,
       _borderColor = borderColor,
       _backgroundColor = backgroundColor;

  BadgeBuilder.base()
    : _backgroundColor = AppColors.gray100,
      _borderColor = AppColors.gray200,
      _textColor = AppColors.gray700,
      _labelFontSize = AppTextStyles.labelMedium.fontSize!;

  BadgeBuilder copyWith({
    Color? backgroundColor,
    Color? borderColor,
    Color? textColor,
    double? labelFontSize,
  }) {
    return BadgeBuilder(
      backgroundColor: backgroundColor ?? _backgroundColor,
      borderColor: borderColor ?? _borderColor,
      textColor: textColor ?? _textColor,
      labelFontSize: labelFontSize ?? _labelFontSize,
    );
  }

  BadgeBuilder get large =>
      copyWith(labelFontSize: AppTextStyles.labelLarge.fontSize);

  BadgeBuilder get medium =>
      copyWith(labelFontSize: AppTextStyles.labelMedium.fontSize);

  BadgeBuilder get small =>
      copyWith(labelFontSize: AppTextStyles.labelSmall.fontSize);

  BadgeBuilder get primary => copyWith(
    backgroundColor: AppColors.brand100,
    borderColor: AppColors.brand200,
    textColor: AppColors.brand700,
  );

  BadgeBuilder get warning => copyWith(
    backgroundColor: AppColors.warning50,
    borderColor: AppColors.warning200,
    textColor: AppColors.warning700,
  );

  Widget trailingIcon({
    required String text,
    required IconData icon,
    void Function()? onTap,
    void Function()? onTrailingTap,
  }) {
    return AppBadge(
      backgroundColor: _backgroundColor,
      borderColor: _borderColor,
      textColor: _textColor,
      labelFontSize: _labelFontSize,
      labelText: text,
      trailing: Icon(icon, color: _textColor, size: _labelFontSize),
      onTap: onTap,
      onTrailingTap: onTrailingTap,
    );
  }

  Widget label({required String text, void Function()? onTap}) {
    return AppBadge(
      backgroundColor: _backgroundColor,
      borderColor: _borderColor,
      textColor: _textColor,
      labelFontSize: _labelFontSize,
      labelText: text,
      onTap: onTap,
    );
  }
}
