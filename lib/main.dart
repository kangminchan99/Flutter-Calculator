import 'package:flutter/material.dart';
import 'package:flutter_calculator/di/provider/calculator_provider.dart';
import 'package:flutter_calculator/ui/pages/calculator_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const CalculatorProvider(child: CalculatorPage()),
    );
  }
}
