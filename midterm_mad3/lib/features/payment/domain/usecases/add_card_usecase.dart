import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../entities/payment_method.dart';
import '../repositories/payment_repository.dart';

class AddCardUseCase {
  final PaymentRepository _repo;
  const AddCardUseCase(this._repo);

  Future<Result<PaymentMethod>> call({
    required String holderName,
    required String cardNumber,
    required String expiry,
    required String cvv,
    required bool save,
  }) {
    final digits = cardNumber.replaceAll(' ', '');
    if (digits.length < 15) {
      return Future.value(const Err(ValidationFailure('Invalid card number.')));
    }
    return _repo.addCard(
      holderName: holderName,
      cardNumber: cardNumber,
      expiry: expiry,
      cvv: cvv,
      save: save,
    );
  }
}
