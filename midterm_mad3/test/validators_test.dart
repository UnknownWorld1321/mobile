import 'package:flutter_test/flutter_test.dart';
import 'package:midterm_mad3/core/utils/validators.dart';
// import 'package:rental_app/utils/validators.dart';

void main() {
  group('Email validation unit tests', () {
    test('valid email returns true', () {
      final result = Validators.isValidEmail('test@email.com'); // Act
      expect(result, true); // Assert
    });

    test('invalid email returns false', () {
      final result = Validators.isValidEmail('testemail.com');
      expect(result, false);
    });

    test('empty email returns false', () {
      final result = Validators.isValidEmail('');
      expect(result, false);
    });

    test('email shorter than 5 characters returns false', () {
      final result = Validators.isValidEmail('a@b'); // only 3 characters
      expect(result, false);
    });
  });
}
