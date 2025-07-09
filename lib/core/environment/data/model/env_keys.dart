enum EnvKeys {
  environment;

  String get key => switch (this) {
    environment => 'ENVIRONMENT',
  };
}
