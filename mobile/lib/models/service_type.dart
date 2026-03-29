class ServiceType {
  final int id;
  final String name;
  final double basePrice;

  ServiceType({required this.id, required this.name, required this.basePrice});

  factory ServiceType.fromJson(Map<String, dynamic> json) {
    return ServiceType(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      basePrice: (json['base_price'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'base_price': basePrice,
  };
}
