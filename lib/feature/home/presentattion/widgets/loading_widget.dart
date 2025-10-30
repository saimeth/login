import 'package:flutter/material.dart';

class LoadingWidget extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color.fromARGB(255, 208, 225, 238),
      child: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}