import '../../../../core/utils/result.dart';
import '../entities/payment_method.dart';
import '../repositories/payment_repository.dart';

class GetPaymentMethodsUseCase {
  final PaymentRepository _repo;
  const GetPaymentMethodsUseCase(this._repo);
  Future<Result<List<PaymentMethod>>> call() => _repo.getPaymentMethods();
}
