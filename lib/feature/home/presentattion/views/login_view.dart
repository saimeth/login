import 'dart:math';

import 'package:app/feature/home/presentattion/bloc/login_bloc.dart';
import 'package:app/feature/home/presentattion/views/home_page.dart';
import 'package:app/feature/home/presentattion/widgets/failure_widget.dart';
import 'package:app/feature/home/presentattion/widgets/initial_widget.dart';
import 'package:app/feature/home/presentattion/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => LoginBloc(),
        child: BlocConsumer<LoginBloc, LoginState>(
          listener: (context, state) {
            if (state is Success){
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (context)=> HomePage(nombre: state.nombre, cedula: state.cedula))
              );
            }
          },
          builder: (context, state) {
            if (state is Initial){
              return InitialWidget();
            } else if (state is loading){
              return LoadingWidget();
            } else {
              return FailureWidget();
            } 
          },
        ),
      )
    );
  }
}
