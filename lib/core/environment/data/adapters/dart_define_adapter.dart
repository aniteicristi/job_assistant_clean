import 'package:job_assistant_clean/core/environment/data/adapters/env_config_adapter.dart';
import 'package:job_assistant_clean/core/environment/data/model/values/app_environment.dart';

class DartDefineEnvConfigAdapter implements EnvConfigAdapter {
  @override
  AppEnvironment get environment =>
      AppEnvironment.fromString(String.fromEnvironment('ENVIRONMENT'));
}
