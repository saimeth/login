import 'dart:collection';

class User{
  final String nombre;
  final String cedula;

  User({ required this.nombre, required this.cedula });

  factory User.fromJson(Map<String, dynamic> json){
    return User(
      nombre: json['nombre'],
      cedula: json['cedula'],
    );
  }

  @override
  String toString() {
    return 'User{nombre: $nombre, cedula: $cedula}';
  }
}

class UserInfo{
  final int id;
  final String nombre;
  final String email;
  final String phone;

  UserInfo({
    required this.id,
    required this.nombre,
    required this.email,
    required this.phone,
  });

  factory UserInfo.fromJson(Map<String, dynamic> json){
    return UserInfo(
      id: json['id'],
      nombre: json['name'],
      email: json['email'],
      phone: json['phone'],
    );
  }
}