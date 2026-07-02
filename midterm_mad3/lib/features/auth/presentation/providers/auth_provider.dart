import 'package:flutter/foundation.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/complete_profile_usecase.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/usecases/reset_password_usecase.dart';
import '../../domain/usecases/sign_in_usecase.dart';

/// Represents where the screen currently is. The UI reads this and reacts.
enum AuthStatus { idle, loading, success, error }

/// The Provider. It holds UI state and calls use cases. Notice it depends on
/// USE CASES (domain), never on the repository impl or datasource directly.
/// That keeps the presentation layer ignorant of Firebase/HTTP/etc.
class AuthProvider extends ChangeNotifier {
  final SignInUseCase _signIn;
  final RegisterUseCase _register;
  final CompleteProfileUseCase _completeProfile;
  final ResetPasswordUseCase _resetPassword;

  AuthProvider({
    required SignInUseCase signIn,
    required RegisterUseCase register,
    required CompleteProfileUseCase completeProfile,
    required ResetPasswordUseCase resetPassword,
  })  : _signIn = signIn,
        _register = register,
        _completeProfile = completeProfile,
        _resetPassword = resetPassword;

  AuthStatus _status = AuthStatus.idle;
  String? _errorMessage;
  User? _user;

  AuthStatus get status => _status;
  String? get errorMessage => _errorMessage;
  User? get user => _user;
  bool get isLoading => _status == AuthStatus.loading;

  Future<bool> signIn(String email, String password) async {
    _setLoading();
    final result = await _signIn(email: email, password: password);
    return _handle(result);
  }

  Future<bool> register(
      String fullName, String email, String password, String confirm) async {
    _setLoading();
    final result = await _register(
      fullName: fullName,
      email: email,
      password: password,
      confirmPassword: confirm,
    );
    return _handle(result);
  }

  Future<bool> completeProfile(String name, String phone, String gender) async {
    _setLoading();
    final result =
        await _completeProfile(name: name, phoneNumber: phone, gender: gender);
    return _handle(result);
  }

  Future<bool> resetPassword(String newPass, String confirm) async {
    _setLoading();
    final result =
        await _resetPassword(newPassword: newPass, confirmPassword: confirm);
    // resetPassword returns Result<void>; map to bool.
    return result.when(
      success: (_) {
        _status = AuthStatus.success;
        notifyListeners();
        return true;
      },
      failure: (f) => _fail(f.message),
    );
  }

  void _setLoading() {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();
  }

  bool _handle(Result<User> result) {
    return result.when(
      success: (user) {
        _user = user;
        _status = AuthStatus.success;
        notifyListeners();
        return true;
      },
      failure: (f) => _fail(f.message),
    );
  }

  bool _fail(String message) {
    _errorMessage = message;
    _status = AuthStatus.error;
    notifyListeners();
    return false;
  }
}
