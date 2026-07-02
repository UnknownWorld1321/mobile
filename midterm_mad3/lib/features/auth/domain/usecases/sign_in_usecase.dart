import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class SignInUseCase {
  final AuthRepository _repo;
  const SignInUseCase(this._repo);

  Future<Result<User>> call({required String email, required String password}) {
    if (email.trim().isEmpty || !email.contains('@')) {
      return Future.value(const Err(ValidationFailure('Enter a valid email.')));
    }
    if (password.length < 6) {
      return Future.value(
          const Err(ValidationFailure('Password must be at least 6 characters.')));
    }
    return _repo.signIn(email: email, password: password);
  }
}
