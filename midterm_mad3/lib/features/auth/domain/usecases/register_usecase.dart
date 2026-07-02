import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository _repo;
  const RegisterUseCase(this._repo);

  Future<Result<User>> call({
    required String fullName,
    required String email,
    required String password,
    required String confirmPassword,
  }) {
    if (fullName.trim().isEmpty) {
      return Future.value(const Err(ValidationFailure('Full name is required.')));
    }
    if (password != confirmPassword) {
      return Future.value(const Err(ValidationFailure('Passwords do not match.')));
    }
    return _repo.register(fullName: fullName, email: email, password: password);
  }
}
