/// Pure business object. No JSON, no Flutter, no Firebase — just data the
/// app cares about. Lives in the domain layer so nothing else depends on it.
class User {
  final String id;
  final String fullName;
  final String email;
  final String? phoneNumber;
  final String? gender;
  final double walletBalance;

  const User({
    required this.id,
    required this.fullName,
    required this.email,
    this.phoneNumber,
    this.gender,
    this.walletBalance = 0,
  });

  User copyWith({
    String? fullName,
    String? phoneNumber,
    String? gender,
    double? walletBalance,
  }) {
    return User(
      id: id,
      email: email,
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      gender: gender ?? this.gender,
      walletBalance: walletBalance ?? this.walletBalance,
    );
  }
}
