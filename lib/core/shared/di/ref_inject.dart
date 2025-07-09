import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:job_assistant_clean/app/mobile/di/di_config.dart' as di;
import 'package:job_assistant_clean/core/shared/domain/contracts/usecase_contract.dart';

extension RefInject on Ref {
  T usecase<T extends Usecase>() => di.getIt<T>();
}
