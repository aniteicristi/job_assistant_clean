import 'package:job_assistant_clean/core/shared/domain/contracts/repository_interface.dart';
import 'package:job_assistant_clean/core/shared/domain/entities/result.dart';
import 'package:job_assistant_clean/core/shared/domain/errors/app_error.dart';
import 'package:job_assistant_clean/features/profile/domain/entities/profile_entity.dart';

typedef GetProfileResult = Result<ProfileEntity, AppError>;

abstract class ProfileRepository implements Repository {
  Future<GetProfileResult> getProfile();
}
