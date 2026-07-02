import '../../../../core/utils/result.dart';
import '../entities/booking.dart';
import '../entities/vehicle.dart';

abstract interface class BookingRepository {
  Future<Result<List<Vehicle>>> getVehicles();
  Future<Result<Vehicle>> getVehicleById(String id);
  Future<Result<Booking>> createBooking({
    required String vehicleId,
    required String pinLocation,
    required DateTime pickupDate,
    String? promoCode,
  });
}
