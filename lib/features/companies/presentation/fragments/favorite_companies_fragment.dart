import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_colors.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_sizes.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_text_styles.dart';
import 'package:job_assistant_clean/features/companies/presentation/riverpod/providers/favorite_companies_provider.dart';
import 'package:skeletonizer/skeletonizer.dart';

class FavoriteCompaniesFragment extends ConsumerWidget {
  const FavoriteCompaniesFragment({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final companies = ref.watch(favoriteCompaniesProvider);
    return companies.when(
      data: (companies) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                companies.isEmpty
                    ? 'No favorite companies'
                    : 'Favorite companies:',
                style: AppTextStyles.bodyLarge.bold.copyWith(
                  color: companies.isEmpty ? AppColors.gray : AppColors.warning,
                ),
              ),
              leading: Icon(
                Icons.star,
                color: companies.isEmpty ? AppColors.gray : AppColors.warning,
              ),
              trailing: companies.isEmpty
                  ? null
                  : Text(
                      '${companies.length}',
                      style: AppTextStyles.bodyLarge.semiBold,
                    ),
            ),
            for (var company in companies)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSizes.xs),
                child: Text(company.name, style: AppTextStyles.bodyLarge),
              ),
          ],
        );
      },
      error: (error, stackTrace) => Text(error.toString()),
      loading: () => Skeletonizer(
        child: Column(
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(BoneMock.fullName),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(BoneMock.fullName),
            ),
          ],
        ),
      ),
    );
  }
}
