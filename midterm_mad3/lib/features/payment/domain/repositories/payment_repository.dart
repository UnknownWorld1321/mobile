import '../../../../core/utils/result.dart';
import '../entities/payment_method.dart';
import '../entities/receipt.dart';

abstract interface class PaymentRepository {
  Future<Result<List<PaymentMethod>>> getPaymentMethods();
  Future<Result<PaymentMethod>> addCard({
    required String holderName,
    required String cardNumber,
    required String expiry,
    required String cvv,
    required bool save,
  });
  Future<Result<Receipt>> processPayment({
    required String bookingId,
    required PaymentType type,
  });
}
