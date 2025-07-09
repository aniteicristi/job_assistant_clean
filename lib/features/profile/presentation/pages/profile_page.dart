import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_colors.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_sizes.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_text_styles.dart';
import 'package:job_assistant_clean/features/companies/presentation/fragments/favorite_companies_fragment.dart';
import 'package:job_assistant_clean/features/profile/presentation/riverpod/notifier/profile_notifier.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileNotifier = ref.watch(profileNotifierProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Your account')),
      drawer: Scaffold.of(context).widget.drawer,
      body: profileNotifier.when(
        data: (data) => Padding(
          padding: const EdgeInsets.all(AppSizes.base),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: SvgPicture.network(
                  'https://api.dicebear.com/9.x/big-smile/svg?seed=${data.profile.email}',
                  width: 150,
                  height: 150,
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.email, color: AppColors.brand),
                title: Text(
                  'Email:',
                  style: AppTextStyles.bodyLarge.bold.copyWith(
                    color: AppColors.brand,
                  ),
                ),
                trailing: Text(
                  data.profile.email,
                  style: AppTextStyles.bodyLarge,
                ),
              ),
              const FavoriteCompaniesFragment(),
              const SizedBox(height: AppSizes.md),
              ElevatedButton(
                onPressed: ref.read(profileNotifierProvider.notifier).logout,
                style: ElevatedButton.styleFrom(
                  side: BorderSide(color: AppColors.black, width: 1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSizes.sm),
                  ),
                  shadowColor: Colors.transparent,
                ),
                child: const Text('Logout'),
              ),
            ],
          ),
        ),
        error: (error, stackTrace) => Center(child: Text(error.toString())),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
