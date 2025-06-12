import 'package:job_assistant_clean/features/companies/data/models/company_size_model.dart';
import 'package:job_assistant_clean/features/companies/domain/entities/company_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'company_model.g.dart';

@JsonSerializable()
class CompanyModel {
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'name')
  final String name;
  @JsonKey(name: 'address')
  final String address;
  @JsonKey(name: 'website')
  final String? website;
  @JsonKey(name: 'email')
  final String? email;
  @JsonKey(name: 'size')
  final CompanySizeModel? size;

  @JsonKey(name: 'hr_email')
  final String? emailHR;
  @JsonKey(name: 'careers_page_hyperlink')
  final String? careersPageLink;

  @JsonKey(name: 'logo_url')
  final String? logoUrl;
  @JsonKey(name: 'linkedin')
  final String? linkedIn;

  @JsonKey(name: 'logo_dark')
  final bool logoDark;

  CompanyModel({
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

  factory CompanyModel.fromJson(Map<String, dynamic> json) =>
      _$CompanyModelFromJson(json);

  Map<String, dynamic> toJson() => _$CompanyModelToJson(this);

  CompanyEntity toEntity() => CompanyEntity(
    id: id,
    name: name,
    address: address,
    email: email,
    website: website,
    size: size?.toCompanySize(),
    logoUrl: logoUrl,
    careersPageLink: careersPageLink,
    emailHR: emailHR,
    linkedIn: linkedIn,
    logoDark: logoDark,
  );
}
