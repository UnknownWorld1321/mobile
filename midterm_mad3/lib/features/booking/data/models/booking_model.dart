import '../../domain/entities/booking.dart';

class BookingModel extends Booking {
  const BookingModel({
    required super.id,
    required super.userId,
    required super.vehicleId,
    required super.pickupDate,
    required super.pinLocation,
    super.promoCode,
    super.status,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'vehicleId': vehicleId,
        'pickupDate': pickupDate.toIso8601String(),
        'pinLocation': pinLocation,
        'promoCode': promoCode,
        'status': status.name,
      };
}
