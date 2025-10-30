import 'dart:developer';

import 'package:app/feature/home/models/modelo.dart';
import 'package:app/feature/services/servicio.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final ApiServices api = ApiServices();

  HomeCubit() : super(HomeInitial());
  
  Future<void> fechData()async{
      emit(Homeloading());
    try {
      final informaciones = await api.getIformacion();

      emit (HomeSuccess(data: informaciones));
    } catch (e) {
      print(e);
      emit(homefailure());
    }
  }
}
