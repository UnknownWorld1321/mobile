import '../../../../core/utils/result.dart';
import '../entities/vehicle.dart';
import '../repositories/booking_repository.dart';

class GetVehiclesUseCase {
  final BookingRepository _repo;
  const GetVehiclesUseCase(this._repo);
  Future<Result<List<Vehicle>>> call() => _repo.getVehicles();
}
