import 'package:job_assistant_clean/features/companies/domain/entities/enum/company_size.dart';

typedef CompanySizeModel = String;

extension ParseCompanySize on CompanySizeModel {
  CompanySizeEntity? toCompanySize() => switch (this) {
    '1to10' => CompanySizeEntity.oneToTen,
    '10to50' => CompanySizeEntity.tenToFifty,
    '50to200' => CompanySizeEntity.fiftyToTwoHundred,
    '200to500' => CompanySizeEntity.twoHundredToFiveHundred,
    'over500' => CompanySizeEntity.overFiveHundred,
    _ => null,
  };
}
