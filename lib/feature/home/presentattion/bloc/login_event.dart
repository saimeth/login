part of 'login_bloc.dart';

sealed class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object> get props => [];
}
class Registrarse extends LoginEvent{
  final String nombre;
  final String cedula;

  const Registrarse({required this.nombre, required this.cedula});

  @override
  List<Object> get props => [nombre, cedula];
}
