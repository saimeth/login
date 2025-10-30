part of 'login_bloc.dart';

sealed class LoginState extends Equatable {
  const LoginState();
  
  @override
  List<Object> get props => [];
}

final class Initial extends LoginState {}
class loading extends LoginState{}


class Failure extends LoginState{
  final String error;

  const Failure({required this.error});

  @override
  List<Object> get props => [error];
}



class Success extends LoginState{
  final String nombre;
  final String cedula;

  const Success({required this.nombre, required this.cedula});

  @override
  List<Object> get props => [nombre, cedula];
}