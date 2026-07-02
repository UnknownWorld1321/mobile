enum BookingStatus { pending, confirmed, completed, cancelled }

class Booking {
  final String id;
  final String userId;
  final String vehicleId;
  final DateTime pickupDate;
  final String pinLocation;
  final String? promoCode;
  final BookingStatus status;

  const Booking({
    required this.id,
    required this.userId,
    required this.vehicleId,
    required this.pickupDate,
    required this.pinLocation,
    this.promoCode,
    this.status = BookingStatus.pending,
  });
}
