/// Everything the E-Receipt screen needs. In DB terms this is a "view" that
/// joins Transaction + Booking + Vehicle.
class Receipt {
  final String bookingId;
  final String vehicleName;
  final String vehicleAddress;
  final double vehicleRating;
  final String phone;
  final String promoCode;
  final String paymentMethodLabel;
  final String transactionId;
  final DateTime pickupDate;
  final double subTotal;
  final double tax;
  final double discount;

  const Receipt({
    required this.bookingId,
    required this.vehicleName,
    required this.vehicleAddress,
    required this.vehicleRating,
    required this.phone,
    required this.promoCode,
    required this.paymentMethodLabel,
    required this.transactionId,
    required this.pickupDate,
    required this.subTotal,
    required this.tax,
    required this.discount,
  });

  double get total => subTotal + tax - discount;
}
