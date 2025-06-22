import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_colors.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_sizes.dart';
import 'package:job_assistant_clean/core/shared/presentation/fragments/no_data_fragment.dart';
import 'package:job_assistant_clean/core/shared/presentation/components/scroll_end_listener.dart';
import 'package:job_assistant_clean/features/companies/presentation/components/company_loading_widget.dart';
import 'package:job_assistant_clean/features/companies/presentation/components/company_profile_widget.dart';
import 'package:job_assistant_clean/features/companies/presentation/riverpod/notifiers/companies_list_notifier.dart';

class CompaniesPage extends ConsumerWidget {
  const CompaniesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(companyListNotifierProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Companies')),
      drawer: Scaffold.of(context).widget.drawer,
      backgroundColor: AppColors.white,
      body: state.when(
        data: (data) {
          if (data.companies.isEmpty) {
            return const Center(child: NoDataFragment());
          }
          return Padding(
            padding: const EdgeInsets.only(
              left: AppSizes.base,
              right: AppSizes.base,
              top: AppSizes.base,
            ),
            child: ScrollEndListener(
              onReachEnd: ref
                  .read(companyListNotifierProvider.notifier)
                  .nextPage,
              child: RefreshIndicator(
                onRefresh: () =>
                    ref.refresh(companyListNotifierProvider.future),
                child: ListView.separated(
                  separatorBuilder: (context, index) => Padding(
                    padding: EdgeInsets.symmetric(vertical: AppSizes.sm),
                    child: const Divider(color: Colors.black12),
                  ),
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  itemCount: data.companies.length + 1,
                  itemBuilder: (context, index) {
                    if (data.companies.length <= index) {
                      if (!data.pageMeta.hasAllPages) {
                        return const Padding(
                          padding: EdgeInsets.symmetric(vertical: AppSizes.lg),
                          child: Center(child: CompanyLoadingWidget()),
                        );
                      } else {
                        return Container();
                      }
                    }
                    return Padding(
                      padding: const EdgeInsets.only(bottom: AppSizes.base),
                      child: CompanyProfileWidget(
                        company: data.companies[index],
                        onPressed: () {},
                      ),
                    );
                  },
                ),
              ),
            ),
          );
        },
        error: (error, stackTrace) => Center(child: Text(error.toString())),
        loading: () => const Center(
          child: Padding(
            padding: EdgeInsets.only(
              left: AppSizes.base,
              right: AppSizes.base,
              top: AppSizes.base,
            ),
            child: CompanyLoadingWidget(count: 3),
          ),
        ),
      ),
    );
  }
}
