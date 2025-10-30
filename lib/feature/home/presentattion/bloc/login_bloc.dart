import 'package:app/feature/services/servicio.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final ApiServices api = ApiServices();


  LoginBloc() : super(Initial()) {
    on<LoginEvent>((event, emit) {
      emit(Initial());
    });


    on<Registrarse>((event, emit) async{
      emit(loading());
      try {
        final response = await api.createUser(
          nombre: event.nombre,
          cedula: event.cedula
        );

        
        emit(Success(nombre: response['nombre'], cedula: response['cedula']));
      } catch (e) {
       emit(Failure(error: e.toString())); 
      }
    });
  }
}