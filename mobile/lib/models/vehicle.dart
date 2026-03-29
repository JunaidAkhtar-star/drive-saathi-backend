class Vehicle {
  final int id;
  final int userId;
  final String brand;
  final String model;
  final String regNo;
  final int year;

  Vehicle({
    required this.id,
    required this.userId,
    required this.brand,
    required this.model,
    required this.regNo,
    this.year = 2024,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      id: json['id'] ?? 0,
      userId: json['user_id'] ?? 0,
      brand: json['brand'] ?? '',
      model: json['model'] ?? '',
      regNo: json['reg_no'] ?? '',
      year: json['year'] ?? 2024,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'user_id': userId,
    'brand': brand,
    'model': model,
    'reg_no': regNo,
    'year': year,
  };
}
