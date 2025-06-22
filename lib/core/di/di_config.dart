import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:job_assistant_clean/core/di/di_config.config.dart';
import 'package:job_assistant_clean/core/di/entities/app_envs.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init', // default
  asExtension: true, // default
)
Future<void> configureDependencies([AppEnvironment? environment]) async =>
    getIt.init(environment: environment);
