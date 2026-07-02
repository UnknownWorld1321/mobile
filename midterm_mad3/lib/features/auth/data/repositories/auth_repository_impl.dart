import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

/// Implements the domain contract by delegating to a datasource and wrapping
/// any thrown Failure/Exception into a Result. This is the ONLY place that
/// knows both "how the data arrives" and "what the domain expects".
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remote;
  AuthRepositoryImpl(this._remote);

  @override
  User? get currentUser => _remote.currentUser;

  @override
  Future<Result<User>> signIn({required String email, required String password}) =>
      _guard(() => _remote.signIn(email, password));

  @override
  Future<Result<User>> register({
    required String fullName,
    required String email,
    required String password,
  }) =>
      _guard(() => _remote.register(fullName, email, password));

  @override
  Future<Result<User>> completeProfile({
    required String name,
    required String phoneNumber,
    required String gender,
  }) =>
      _guard(() => _remote.completeProfile(name, phoneNumber, gender));

  @override
  Future<Result<void>> resetPassword({required String newPassword}) =>
      _guard(() => _remote.resetPassword(newPassword));

  /// Shared try/catch so each method stays a one-liner.
  Future<Result<T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Success(await action());
    } on Failure catch (f) {
      return Err(f);
    } catch (_) {
      return const Err(ServerFailure());
    }
  }
}
