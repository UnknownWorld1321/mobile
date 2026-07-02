import '../../../../core/utils/result.dart';
import '../entities/user.dart';

/// The CONTRACT. Domain declares what it needs; the data layer provides the
/// concrete implementation. Swapping the mock datasource for Firebase later
/// means writing a new impl of this — nothing above this line changes.
abstract interface class AuthRepository {
  Future<Result<User>> signIn({required String email, required String password});

  Future<Result<User>> register({
    required String fullName,
    required String email,
    required String password,
  });

  Future<Result<User>> completeProfile({
    required String name,
    required String phoneNumber,
    required String gender,
  });

  Future<Result<void>> resetPassword({required String newPassword});

  User? get currentUser;
}
