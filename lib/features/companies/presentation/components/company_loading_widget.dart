import 'package:flutter/material.dart';
import 'package:job_assistant_clean/core/design/presentation/components/atoms/app_sizes.dart';
import 'package:job_assistant_clean/features/companies/domain/entities/company_entity.dart';
import 'package:job_assistant_clean/features/companies/domain/entities/enum/company_size.dart';
import 'package:job_assistant_clean/features/companies/presentation/components/company_profile_widget.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CompanyLoadingWidget extends StatelessWidget {
  const CompanyLoadingWidget({super.key, this.count = 1});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      ignoreContainers: true,
      child: ListView(
        shrinkWrap: true,
        children: [
          ...List.generate(
            count,
            (_) => Padding(
              padding: const EdgeInsets.only(bottom: AppSizes.base),
              child: CompanyProfileWidget(
                company: CompanyEntity(
                  id: '',
                  name: BoneMock.words(2),
                  address: BoneMock.address,
                  size: CompanySizeEntity.oneToTen,
                  logoUrl: BoneMock.title,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
