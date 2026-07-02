import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../repositories/auth_repository.dart';

class ResetPasswordUseCase {
  final AuthRepository _repo;
  const ResetPasswordUseCase(this._repo);

  Future<Result<void>> call({
    required String newPassword,
    required String confirmPassword,
  }) {
    if (newPassword != confirmPassword) {
      return Future.value(const Err(ValidationFailure('Passwords do not match.')));
    }
    return _repo.resetPassword(newPassword: newPassword);
  }
}
