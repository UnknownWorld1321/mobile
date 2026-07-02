import '../../domain/entities/vehicle.dart';

class VehicleModel extends Vehicle {
  const VehicleModel({
    required super.id,
    required super.name,
    required super.address,
    required super.rating,
    required super.reviewCount,
    required super.pricePerDay,
    required super.description,
    super.imageUrl,
  });

  factory VehicleModel.fromJson(Map<String, dynamic> j) => VehicleModel(
        id: j['id'] as String,
        name: j['name'] as String,
        address: j['address'] as String,
        rating: (j['rating'] as num).toDouble(),
        reviewCount: j['reviewCount'] as int,
        pricePerDay: (j['pricePerDay'] as num).toDouble(),
        description: j['description'] as String? ?? '',
        imageUrl: j['imageUrl'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'address': address,
        'rating': rating,
        'reviewCount': reviewCount,
        'pricePerDay': pricePerDay,
        'description': description,
        'imageUrl': imageUrl,
      };
}
