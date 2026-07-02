import '../../../../core/error/failures.dart';
import '../models/user_model.dart';

/// The datasource abstraction. Right now it's an in-memory fake so the app
/// runs with zero backend. Next prompt: a FirebaseAuthDataSource implements
/// this same interface using FirebaseAuth + Firestore.
abstract interface class AuthRemoteDataSource {
  Future<UserModel> signIn(String email, String password);
  Future<UserModel> register(String fullName, String email, String password);
  Future<UserModel> completeProfile(String name, String phone, String gender);
  Future<void> resetPassword(String newPassword);
  UserModel? get currentUser;
}

/// Simple mock: pretends to hit a server (with a small delay) and stores the
/// "logged in" user in memory.
class InMemoryAuthDataSource implements AuthRemoteDataSource {
  UserModel? _current;

  @override
  UserModel? get currentUser => _current;

  Future<T> _simulate<T>(T Function() body) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return body();
  }

  @override
  Future<UserModel> signIn(String email, String password) => _simulate(() {
        // Fake credential check.
        if (password == 'wrong') throw const AuthFailure();
        _current = UserModel(
          id: 'u_001',
          fullName: 'Jennifer Aaker',
          email: email,
          walletBalance: 2400,
        );
        return _current!;
      });

  @override
  Future<UserModel> register(String fullName, String email, String password) =>
      _simulate(() {
        _current = UserModel(
          id: 'u_${DateTime.now().millisecondsSinceEpoch}',
          fullName: fullName,
          email: email,
          walletBalance: 2400,
        );
        return _current!;
      });

  @override
  Future<UserModel> completeProfile(String name, String phone, String gender) =>
      _simulate(() {
        final base = _current ??
            UserModel(id: 'u_temp', fullName: name, email: 'unknown@mail.com');
        _current = UserModel(
          id: base.id,
          fullName: name,
          email: base.email,
          phoneNumber: phone,
          gender: gender,
          walletBalance: base.walletBalance,
        );
        return _current!;
      });

  @override
  Future<void> resetPassword(String newPassword) =>
      _simulate(() {/* pretend to update */});
}
