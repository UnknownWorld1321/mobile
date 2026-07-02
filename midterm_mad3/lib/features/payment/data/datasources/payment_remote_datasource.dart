import '../../domain/entities/payment_method.dart';
import '../models/payment_method_model.dart';
import '../models/receipt_model.dart';

abstract interface class PaymentRemoteDataSource {
  Future<List<PaymentMethodModel>> getPaymentMethods();
  Future<PaymentMethodModel> addCard(
      String holder, String number, String expiry, String cvv, bool save);
  Future<ReceiptModel> processPayment(String bookingId, PaymentType type);
}

class InMemoryPaymentDataSource implements PaymentRemoteDataSource {
  final List<PaymentMethodModel> _methods = [
    const PaymentMethodModel(
        id: 'pm_wallet', type: PaymentType.wallet, label: 'Wallet', isDefault: true),
    const PaymentMethodModel(id: 'pm_paypal', type: PaymentType.paypal, label: 'Paypal'),
    const PaymentMethodModel(id: 'pm_apple', type: PaymentType.applePay, label: 'Apple Pay'),
    const PaymentMethodModel(id: 'pm_google', type: PaymentType.googlePay, label: 'Google Pay'),
  ];

  Future<T> _delay<T>(T value) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return value;
  }

  @override
  Future<List<PaymentMethodModel>> getPaymentMethods() => _delay(_methods);

  @override
  Future<PaymentMethodModel> addCard(
      String holder, String number, String expiry, String cvv, bool save) {
    final last4 = number.replaceAll(' ', '');
    final model = PaymentMethodModel(
      id: 'pm_${DateTime.now().millisecondsSinceEpoch}',
      type: PaymentType.card,
      label: 'Card •••• ${last4.substring(last4.length - 4)}',
      cardHolderName: holder,
      cardLast4: last4.substring(last4.length - 4),
      expiryDate: expiry,
    );
    if (save) _methods.add(model);
    return _delay(model);
  }

  @override
  Future<ReceiptModel> processPayment(String bookingId, PaymentType type) {
    return _delay(ReceiptModel(
      bookingId: bookingId,
      vehicleName: 'Mountain Bike 123',
      vehicleAddress: '6045 Talisay City, Cebu Philippines',
      vehicleRating: 4.9,
      phone: '+63 945-2931-945',
      promoCode: '#ASD123456',
      paymentMethodLabel: type == PaymentType.cash ? 'On Hand ( Cash )' : type.name,
      transactionId: 'ASD123ZXCV',
      pickupDate: DateTime(2026, 5, 11),
      subTotal: 1260,
      tax: 226,
      discount: 50,
    ));
  }
}
