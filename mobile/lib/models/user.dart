class User {
  final int id;
  final String phone;
  final String name;
  final bool isVerified;

  User({
    required this.id,
    required this.phone,
    this.name = '',
    this.isVerified = false,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      phone: json['phone'] ?? '',
      name: json['name'] ?? '',
      isVerified: json['is_verified'] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'phone': phone,
    'name': name,
    'is_verified': isVerified,
  };
}
