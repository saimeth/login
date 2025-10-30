import 'package:app/feature/home/presentattion/views/login_view.dart';
import 'package:app/feature/home/presentattion/widgets/failure_widget.dart';
import 'package:app/feature/home/presentattion/widgets/initial_widget.dart';
import 'package:app/feature/home/presentattion/widgets/loading_widget.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: LoginView(),
      )
    );
  }
}
