import 'package:flutter/material.dart';

class CalculatorBoard extends StatelessWidget {
  final String number;
  const CalculatorBoard({super.key, required this.number});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200,
      color: Colors.brown,
      padding: const EdgeInsets.all(20),
      child: Align(
        alignment: Alignment.bottomRight,
        child: Text(
          number,
          style: TextStyle(fontSize: 48, color: Colors.white),
        ),
      ),
    );
  }
}
