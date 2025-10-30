import 'package:flutter/material.dart';

class FailureWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color.fromARGB(255, 208, 225, 238),
      child: Center(
        child: Image.network(
          'https://i.imgur.com/jBCj27A.png',
          width: 120,
          height: 120,
        ),
      ),
    );
  }
}