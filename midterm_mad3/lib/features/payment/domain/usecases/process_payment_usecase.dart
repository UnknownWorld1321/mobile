import '../../../../core/utils/result.dart';
import '../entities/payment_method.dart';
import '../entities/receipt.dart';
import '../repositories/payment_repository.dart';

class ProcessPaymentUseCase {
  final PaymentRepository _repo;
  const ProcessPaymentUseCase(this._repo);

  Future<Result<Receipt>> call({
    required String bookingId,
    required PaymentType type,
  }) =>
      _repo.processPayment(bookingId: bookingId, type: type);
}
