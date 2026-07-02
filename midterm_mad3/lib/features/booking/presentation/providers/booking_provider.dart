import 'package:flutter/foundation.dart';
import '../../domain/entities/booking.dart';
import '../../domain/entities/vehicle.dart';
import '../../domain/usecases/create_booking_usecase.dart';
import '../../domain/usecases/get_vehicle_detail_usecase.dart';
import '../../domain/usecases/get_vehicles_usecase.dart';

enum ViewState { idle, loading, loaded, error }

class BookingProvider extends ChangeNotifier {
  final GetVehiclesUseCase _getVehicles;
  final GetVehicleDetailUseCase _getDetail;
  final CreateBookingUseCase _createBooking;

  BookingProvider({
    required GetVehiclesUseCase getVehicles,
    required GetVehicleDetailUseCase getDetail,
    required CreateBookingUseCase createBooking,
  })  : _getVehicles = getVehicles,
        _getDetail = getDetail,
        _createBooking = createBooking;

  ViewState _state = ViewState.idle;
  List<Vehicle> _vehicles = [];
  Vehicle? _selected;
  Booking? _lastBooking;
  String? _error;

  ViewState get state => _state;
  List<Vehicle> get vehicles => _vehicles;
  Vehicle? get selected => _selected;
  Booking? get lastBooking => _lastBooking;
  String? get error => _error;

  Future<void> loadVehicles() async {
    _state = ViewState.loading;
    notifyListeners();
    final result = await _getVehicles();
    result.when(
      success: (list) {
        _vehicles = list;
        _state = ViewState.loaded;
      },
      failure: (f) {
        _error = f.message;
        _state = ViewState.error;
      },
    );
    notifyListeners();
  }

  Future<void> selectVehicle(String id) async {
    final result = await _getDetail(id);
    result.when(
      success: (v) => _selected = v,
      failure: (f) => _error = f.message,
    );
    notifyListeners();
  }

  Future<bool> book({
    required String vehicleId,
    required String pinLocation,
    required DateTime pickupDate,
    String? promoCode,
  }) async {
    final result = await _createBooking(
      vehicleId: vehicleId,
      pinLocation: pinLocation,
      pickupDate: pickupDate,
      promoCode: promoCode,
    );
    return result.when(
      success: (b) {
        _lastBooking = b;
        notifyListeners();
        return true;
      },
      failure: (f) {
        _error = f.message;
        notifyListeners();
        return false;
      },
    );
  }
}
