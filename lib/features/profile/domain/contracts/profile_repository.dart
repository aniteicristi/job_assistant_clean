import 'package:job_assistant_clean/core/shared/domain/entities/result.dart';
import 'package:job_assistant_clean/core/shared/domain/errors/app_error.dart';
import 'package:job_assistant_clean/features/profile/domain/entities/profile_entity.dart';

abstract class ProfileRepository {
  Future<Result<ProfileEntity, AppError>> getProfile();
}
