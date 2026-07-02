import '../models/booking_model.dart';
import '../models/vehicle_model.dart';

abstract interface class BookingRemoteDataSource {
  Future<List<VehicleModel>> getVehicles();
  Future<VehicleModel> getVehicleById(String id);
  Future<BookingModel> createBooking(BookingModel booking);
}

/// Mock catalogue matching the Figma content ("Mountain Bike 123").
class InMemoryBookingDataSource implements BookingRemoteDataSource {
  static final _catalogue = <VehicleModel>[
    const VehicleModel(
      id: 'v_001',
      name: 'Mountain Bike 123',
      address: '6045 Talisay City, Cebu Philippines',
      rating: 4.9,
      reviewCount: 5400,
      pricePerDay: 150,
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do '
          'eiusmod tempor incididunt ut labore et dolore magna aliqua.',
    ),
  ];

  Future<T> _delay<T>(T value) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return value;
  }

  @override
  Future<List<VehicleModel>> getVehicles() => _delay(_catalogue);

  @override
  Future<VehicleModel> getVehicleById(String id) =>
      _delay(_catalogue.firstWhere((v) => v.id == id));

  @override
  Future<BookingModel> createBooking(BookingModel booking) => _delay(booking);
}
