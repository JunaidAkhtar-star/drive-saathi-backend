class Booking {
  final int id;
  final int userId;
  final int vehicleId;
  final int serviceTypeId;
  final int? oemGarageId;
  final String status;
  final double price;
  final DateTime? createdAt;
  final String? vehicleName;
  final String? garageName;
  final String? serviceName;

  Booking({
    required this.id,
    required this.userId,
    required this.vehicleId,
    required this.serviceTypeId,
    this.oemGarageId,
    required this.status,
    required this.price,
    this.createdAt,
    this.vehicleName,
    this.garageName,
    this.serviceName,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'] ?? 0,
      userId: json['user_id'] ?? 0,
      vehicleId: json['vehicle_id'] ?? 0,
      serviceTypeId: json['service_type_id'] ?? 0,
      oemGarageId: json['oem_garage_id'],
      status: json['status'] ?? 'pending',
      price: (json['price'] ?? 0).toDouble(),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      vehicleName: json['vehicle_name'],
      garageName: json['garage_name'],
      serviceName: json['service_name'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'user_id': userId,
        'vehicle_id': vehicleId,
        'service_type_id': serviceTypeId,
        'oem_garage_id': oemGarageId,
        'status': status,
        'price': price,
      };

  // Getters for UI
  String get serviceType => serviceName ?? 'Service';

  String get garage => garageName ?? 'Garage';

  String get vehicle => vehicleName ?? 'Vehicle';

  String get priceText => '₹${price.toStringAsFixed(0)}';

  String get statusText {
    switch (status) {
      case 'pending':
        return 'Pending';
      case 'assigned':
        return 'Assigned';
      case 'in_progress':
        return 'In Progress';
      case 'completed':
        return 'Completed';
      default:
        return status;
    }
  }

  int get etaMinutes {
    if (status == 'completed') return 0;
    if (status == 'assigned') return 25;
    if (status == 'in_progress') return 10;
    return 30;
  }
}
