// This class holds simple validation rules.
// I keep them in one place so I can reuse them AND easily test them.
//
// Note: in this app the "username" is the email (it's the login field).
class Validators {
  // Checks if the email (used as the username / login) is valid.
  // Rules:
  //  - it must NOT be empty
  //  - it must be at least 5 characters long   <-- professor's requirement
  //  - it must contain an "@" symbol
  //
  // Returns true if the email is valid, false if it is not.
  static bool isValidEmail(String email) {
    if (email.isEmpty) {
      return false;
    }
    if (email.length < 5) {
      return false;
    }
    if (!email.contains('@')) {
      return false;
    }
    return true;
  }
}
