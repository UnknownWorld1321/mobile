import '../../../../core/utils/result.dart';
import '../entities/vehicle.dart';
import '../repositories/booking_repository.dart';

class GetVehicleDetailUseCase {
  final BookingRepository _repo;
  const GetVehicleDetailUseCase(this._repo);
  Future<Result<Vehicle>> call(String id) => _repo.getVehicleById(id);
}
