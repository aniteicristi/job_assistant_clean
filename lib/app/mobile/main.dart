import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:job_assistant_clean/app/mobile/app.dart';
import 'package:job_assistant_clean/app/mobile/di/mobile_app_module.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final container = ProviderContainer();
  await container.read(initProvider.future);
  runApp(UncontrolledProviderScope(container: container, child: const App()));
}
