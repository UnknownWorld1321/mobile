class Vehicle {
  final String id;
  final String name;
  final String address;
  final double rating;
  final int reviewCount;
  final double pricePerDay;
  final String description;
  final String imageUrl;

  const Vehicle({
    required this.id,
    required this.name,
    required this.address,
    required this.rating,
    required this.reviewCount,
    required this.pricePerDay,
    required this.description,
    this.imageUrl = '',
  });
}
