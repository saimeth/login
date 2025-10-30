
import 'package:app/feature/home/presentattion/bloc/login_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class InitialWidget extends StatelessWidget {
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController cedulaController = TextEditingController();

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
      child: Container(
        padding: const EdgeInsets.all(20),
        width: 300,
        height: 350,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFb6f3c9), Color(0xFF4766f4)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Crear Usuario',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 124, 124, 124),
              ),
            ),


            SizedBox(height: 20),


            TextField(
              controller: cedulaController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'cédula',
              ),
            ),


            SizedBox(height: 20),


            TextField(
              controller: nombreController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Nombre',
              ),
            ),


            SizedBox(height: 20),


            ElevatedButton(
              onPressed: () {
                context.read<LoginBloc>().add(Registrarse(
                  nombre: nombreController.text.trim(), 
                  cedula: cedulaController.text.trim()
                ));
              },
              child: Text('Registrarse'),
            ),
          ],
        ),
      ),
    ),
    );
  }
}