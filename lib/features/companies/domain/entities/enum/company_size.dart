enum CompanySizeEntity {
  oneToTen,
  tenToFifty,
  fiftyToTwoHundred,
  twoHundredToFiveHundred,
  overFiveHundred;

  String get formatted => switch (this) {
    CompanySizeEntity.oneToTen => '1 - 10',
    CompanySizeEntity.tenToFifty => '10 - 50',
    CompanySizeEntity.fiftyToTwoHundred => '50 - 200',
    CompanySizeEntity.twoHundredToFiveHundred => '200 - 500',
    CompanySizeEntity.overFiveHundred => '500+',
  };
}
