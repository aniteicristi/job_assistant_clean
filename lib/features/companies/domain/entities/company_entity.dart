import 'package:job_assistant_clean/features/companies/domain/entities/enum/company_size.dart';

class CompanyEntity {
  CompanyEntity({
    required this.id,
    required this.name,
    required this.address,
    this.email,
    this.website,
    this.size,
    this.logoUrl,
    this.careersPageLink,
    this.emailHR,
    this.linkedIn,
    this.logoDark = false,
  });

  final String id;
  final String name;
  final String address;
  final String? website;
  final String? email;
  final CompanySizeEntity? size;
  final String? emailHR;
  final String? careersPageLink;
  final String? logoUrl;
  final String? linkedIn;
  final bool logoDark;
}
