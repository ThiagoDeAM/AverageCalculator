import 'package:flutter/material.dart';
import 'ui/home_page.dart';

void main() {
  runApp(const AverageCalculatorApp());
}

class AverageCalculatorApp extends StatelessWidget {
  const AverageCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculador de Média',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: false,
      ),
      home: const HomePage(),
    );
  }
}
