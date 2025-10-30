import 'package:app/feature/home/models/modelo.dart';
import 'package:flutter/material.dart';

class SuccessWidget extends StatelessWidget {
  final UserInfo info;
  const SuccessWidget({super.key, required this.info});
  @override
  
  Widget build(BuildContext context) {
     return Container(
        height: 270,
        width: 400,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 194, 204, 252),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 80),
              Text("Name: ${info.nombre}", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
              SizedBox(height: 20),
              Text("Gmail: ${info.email}", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
              SizedBox(height: 20),
              Text("Phone: ${info.phone}", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
            ],
          ),
        ),
      );
  }
}