import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:job_assistant_clean/core/environment/data/adapters/dart_define_adapter.dart';
import 'package:job_assistant_clean/core/environment/data/adapters/env_config_adapter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'environment_module.g.dart';

@riverpod
EnvConfigAdapter envConfigAdapter(Ref ref) {
  return DartDefineEnvConfigAdapter();
}
