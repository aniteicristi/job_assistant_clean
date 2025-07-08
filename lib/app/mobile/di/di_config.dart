import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:job_assistant_clean/app/mobile/di/di_config.config.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init', // default
  asExtension: true, // default
)
Future<void> configureDependencies() async => getIt.init();
