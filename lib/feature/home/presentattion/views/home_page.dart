import 'package:app/feature/home/presentattion/cubit/home_cubit.dart';
import 'package:app/feature/home/presentattion/widgets/failure_widget.dart';
import 'package:app/feature/home/presentattion/widgets/success_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  final String nombre;
  final String cedula;

  const HomePage({super.key, required this.nombre, required this.cedula});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 208, 225, 238), 
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Registro de Usuario'),
        backgroundColor: const Color.fromARGB(255, 194, 204, 252),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.network(
              "https://plus.unsplash.com/premium_photo-1690407617542-2f210cf20d7e?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8cGVyc29uYXxlbnwwfHwwfHx8MA%3D%3D",
              width: 200,
              height: 200,
            ),
            SizedBox(height: 45),

            BlocProvider(create: (BuildContext context) => HomeCubit()..fechData(),
            child: BlocBuilder <HomeCubit, HomeState>(
              builder: (context, state){
                if (state is Homeloading){
                  return CircularProgressIndicator();
                } else if (state is HomeSuccess){
                  final info = state.data;
                  return SuccessWidget(info: info);
                } else if (state is homefailure){
                  return FailureWidget();
                } else {
                  return SizedBox.shrink(); 
                }
              },
            ),
            ),
           
          ],
        ),
      ),
    );
  }
}