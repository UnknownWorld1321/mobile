import '../../../../core/utils/result.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class CompleteProfileUseCase {
  final AuthRepository _repo;
  const CompleteProfileUseCase(this._repo);

  Future<Result<User>> call({
    required String name,
    required String phoneNumber,
    required String gender,
  }) =>
      _repo.completeProfile(name: name, phoneNumber: phoneNumber, gender: gender);
}
