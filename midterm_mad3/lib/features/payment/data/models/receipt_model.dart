import '../../domain/entities/receipt.dart';

class ReceiptModel extends Receipt {
  const ReceiptModel({
    required super.bookingId,
    required super.vehicleName,
    required super.vehicleAddress,
    required super.vehicleRating,
    required super.phone,
    required super.promoCode,
    required super.paymentMethodLabel,
    required super.transactionId,
    required super.pickupDate,
    required super.subTotal,
    required super.tax,
    required super.discount,
  });
}
