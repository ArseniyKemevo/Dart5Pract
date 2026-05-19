import 'identity.dart';

class User implements Identity {
  @override
  final String id;
  final String roleId;
  final String name;
  final String email;
  final String? phone;

  const User({
    required this.id,
    required this.roleId,
    required this.name,
    required this.email,
    this.phone,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'role_id': roleId,
        'name': name,
        'email': email,
        'phone': phone,
      };

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] as String,
      roleId: map['role_id'] as String,
      name: map['name'] as String,
      email: map['email'] as String,
      phone: map['phone'] as String?,
    );
  }

  @override
  String toString() => "Пользователь $name ($email)";
}