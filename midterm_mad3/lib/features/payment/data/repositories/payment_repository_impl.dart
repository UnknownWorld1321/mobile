import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/payment_method.dart';
import '../../domain/entities/receipt.dart';
import '../../domain/repositories/payment_repository.dart';
import '../datasources/payment_remote_datasource.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  final PaymentRemoteDataSource _remote;
  PaymentRepositoryImpl(this._remote);

  @override
  Future<Result<List<PaymentMethod>>> getPaymentMethods() =>
      _guard(() => _remote.getPaymentMethods());

  @override
  Future<Result<PaymentMethod>> addCard({
    required String holderName,
    required String cardNumber,
    required String expiry,
    required String cvv,
    required bool save,
  }) =>
      _guard(() => _remote.addCard(holderName, cardNumber, expiry, cvv, save));

  @override
  Future<Result<Receipt>> processPayment({
    required String bookingId,
    required PaymentType type,
  }) =>
      _guard(() => _remote.processPayment(bookingId, type));

  Future<Result<T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Success(await action());
    } catch (_) {
      return const Err(ServerFailure());
    }
  }
}
