enum UserRole { farmer, buyer, admin, staff }

class User {
  final String id;
  final String name;
  final String email;
  final UserRole role;
  final String? avatar;
  final String? phone;
  final String? location;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.avatar,
    this.phone,
    this.location,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      role: UserRole.values.firstWhere(
        (e) => e.toString().split('.').last == json['role'],
        orElse: () => UserRole.buyer,
      ),
      avatar: json['avatar'] as String?,
      phone: json['phone'] as String?,
      location: json['location'] as String?,
    );
  }
}
