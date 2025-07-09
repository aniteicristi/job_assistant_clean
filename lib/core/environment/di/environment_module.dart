import 'package:injectable/injectable.dart';
import 'package:job_assistant_clean/core/environment/data/adapters/dart_define_adapter.dart';
import 'package:job_assistant_clean/core/environment/data/adapters/env_config_adapter.dart';

@module
abstract class EnvironmentModule {
  @Singleton(as: EnvConfigAdapter)
  DartDefineEnvConfigAdapter get dartDefineAdapter;
}
