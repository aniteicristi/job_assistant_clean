import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_sizes.dart';
import 'package:job_assistant_clean/features/companies/domain/entities/company_entity.dart';
import 'package:job_assistant_clean/features/companies/domain/entities/enum/company_size.dart';
import 'package:job_assistant_clean/features/favorites/presentation/components/favorite_button.dart';

import 'package:skeletonizer/skeletonizer.dart';

class CompanyProfileWidget extends ConsumerWidget {
  const CompanyProfileWidget({
    required this.company,
    super.key,
    this.onPressed,
  });

  final CompanyEntity company;
  final VoidCallback? onPressed;

  String formatCompanySize(CompanySizeEntity size) => switch (size) {
    CompanySizeEntity.oneToTen => '1 - 10',
    CompanySizeEntity.tenToFifty => '10 - 50',
    CompanySizeEntity.fiftyToTwoHundred => '50 - 200',
    CompanySizeEntity.twoHundredToFiveHundred => '200 - 500',
    CompanySizeEntity.overFiveHundred => '500+',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return InkWell(
      onTap: onPressed,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSizes.base,
        children: [
          if (company.logoUrl != null)
            Skeleton.leaf(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(
                    Radius.circular(AppSizes.sm),
                  ),
                  border: Border.all(color: Colors.black87),
                  color: company.logoDark ? Colors.black87 : Colors.white,
                ),
                padding: const EdgeInsets.all(AppSizes.md),
                child: Center(
                  child: company.logoUrl!.startsWith('http')
                      ? SvgPicture.network(
                          company.logoUrl!,
                          width: double.infinity,
                          height: AppSizes.xxl,
                        )
                      : const SizedBox(
                          height: AppSizes.xxl,
                          width: double.infinity,
                        ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(AppSizes.sm),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSizes.sm,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      company.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: AppSizes.md,
                      ),
                    ),
                    const Spacer(),
                    FavoriteButton(companyId: company.id),
                  ],
                ),
                RichText(
                  overflow: TextOverflow.fade,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Address: ',
                        style: TextStyle(
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.w600,
                          fontSize: AppSizes.base,
                        ),
                      ),
                      TextSpan(
                        text: company.address,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: AppSizes.base,
                        ),
                      ),
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: Padding(
                          padding: const EdgeInsets.only(left: AppSizes.xxs),
                          child: Icon(
                            Icons.pin_drop,
                            size: AppSizes.base,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (company.size != null)
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Size: ',
                          style: TextStyle(
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.w600,
                            fontSize: AppSizes.base,
                          ),
                        ),
                        TextSpan(
                          text: formatCompanySize(company.size!),
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: AppSizes.base,
                          ),
                        ),
                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: Padding(
                            padding: const EdgeInsets.only(left: AppSizes.xxs),
                            child: Icon(
                              Icons.people,
                              size: AppSizes.base,
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                        ),
                      ],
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
