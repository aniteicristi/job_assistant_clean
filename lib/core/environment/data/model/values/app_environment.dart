enum AppEnvironment {
  development,
  production;

  static AppEnvironment fromString(String value) {
    return switch (value) {
      'dev' => development,
      'prod' => production,
      _ => throw Exception('Invalid environment: $value'),
    };
  }
}
