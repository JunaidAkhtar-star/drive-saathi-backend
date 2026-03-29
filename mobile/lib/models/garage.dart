class Garage {
  final int id;
  final String brand;
  final String name;
  final double lat;
  final double lng;
  final String address;
  final double? distance;

  Garage({
    required this.id,
    required this.brand,
    required this.name,
    required this.lat,
    required this.lng,
    required this.address,
    this.distance,
  });

  factory Garage.fromJson(Map<String, dynamic> json) {
    return Garage(
      id: json['id'] ?? 0,
      brand: json['brand'] ?? '',
      name: json['name'] ?? '',
      lat: (json['lat'] ?? 0).toDouble(),
      lng: (json['lng'] ?? 0).toDouble(),
      address: json['address'] ?? '',
      distance: json['distance']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'brand': brand,
    'name': name,
    'lat': lat,
    'lng': lng,
    'address': address,
  };
}
