import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/booking.dart';
import '../../domain/entities/vehicle.dart';
import '../../domain/repositories/booking_repository.dart';
import '../datasources/booking_remote_datasource.dart';
import '../models/booking_model.dart';

class BookingRepositoryImpl implements BookingRepository {
  final BookingRemoteDataSource _remote;
  BookingRepositoryImpl(this._remote);

  @override
  Future<Result<List<Vehicle>>> getVehicles() =>
      _guard(() => _remote.getVehicles());

  @override
  Future<Result<Vehicle>> getVehicleById(String id) =>
      _guard(() => _remote.getVehicleById(id));

  @override
  Future<Result<Booking>> createBooking({
    required String vehicleId,
    required String pinLocation,
    required DateTime pickupDate,
    String? promoCode,
  }) =>
      _guard(() => _remote.createBooking(BookingModel(
            id: 'b_${DateTime.now().millisecondsSinceEpoch}',
            userId: 'u_001',
            vehicleId: vehicleId,
            pickupDate: pickupDate,
            pinLocation: pinLocation,
            promoCode: promoCode,
            status: BookingStatus.confirmed,
          )));

  Future<Result<T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Success(await action());
    } catch (_) {
      return const Err(ServerFailure());
    }
  }
}
