import '../../../../core/utils/result.dart';
import '../entities/booking.dart';
import '../repositories/booking_repository.dart';

class CreateBookingUseCase {
  final BookingRepository _repo;
  const CreateBookingUseCase(this._repo);

  Future<Result<Booking>> call({
    required String vehicleId,
    required String pinLocation,
    required DateTime pickupDate,
    String? promoCode,
  }) =>
      _repo.createBooking(
        vehicleId: vehicleId,
        pinLocation: pinLocation,
        pickupDate: pickupDate,
        promoCode: promoCode,
      );
}
