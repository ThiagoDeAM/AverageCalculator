import 'package:flutter/material.dart';
import '../models/student_average.dart';
import '../services/average_calculator_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _grade1Controller = TextEditingController();
  final _grade2Controller = TextEditingController();
  final _grade3Controller = TextEditingController();

  final _calculatorService = AverageCalculatorService();

  StudentAverage? _result;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _grade1Controller.dispose();
    _grade2Controller.dispose();
    _grade3Controller.dispose();
    super.dispose();
  }

  StudentAverage? _getStudentData() {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();

    final grade1 = _parseGrade(_grade1Controller.text);
    final grade2 = _parseGrade(_grade2Controller.text);
    final grade3 = _parseGrade(_grade3Controller.text);

    final errorMessage = _validateFields(
      name: name,
      email: email,
      grade1: grade1,
      grade2: grade2,
      grade3: grade3,
    );

    if (errorMessage != null) {
      _showError(errorMessage);
      return null;
    }

    return StudentAverage(
      name: name,
      email: email,
      grade1: grade1!,
      grade2: grade2!,
      grade3: grade3!,
      average: 0,
    );
  }

  double? _parseGrade(String value) {
    return double.tryParse(value.replaceAll(',', '.'));
  }

  String? _validateFields({
    required String name,
    required String email,
    required double? grade1,
    required double? grade2,
    required double? grade3,
  }) {
    if (name.isEmpty ||
        email.isEmpty ||
        grade1 == null ||
        grade2 == null ||
        grade3 == null) {
      return 'Preencha todos os campos corretamente.';
    }

    if (!isValidEmail(email)) {
      return 'Email inválido.';
    }

    if (!_isValidGrade(grade1) ||
        !_isValidGrade(grade2) ||
        !_isValidGrade(grade3)) {
      return 'As notas devem estar entre 0 e 10.';
    }

    return null;
  }

  bool isValidEmail(String email) {
    final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+$');
    return regex.hasMatch(email);
  }

  bool _isValidGrade(double grade) {
    return grade >= 0 && grade <= 10;
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _calculateAverage() {
    final studentData = _getStudentData();

    if (studentData == null) {
      return;
    }

    final average = _calculatorService.calculate(
      studentData.grade1,
      studentData.grade2,
      studentData.grade3,
    );

    setState(() {
      _result = studentData.copyWith(average: average);
    });
  }

  void _clearFields() {
    setState(() {
      _nameController.clear();
      _emailController.clear();
      _grade1Controller.clear();
      _grade2Controller.clear();
      _grade3Controller.clear();
      _result = null;
    });
  }

  String _formatNumber(double value) {
    return value.toStringAsFixed(1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trabalho - DMDM 2026'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'CALCULADOR DE MÉDIA',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'NOME',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'E-MAIL',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _grade1Controller,
                    decoration: const InputDecoration(
                      labelText: 'Nota 1',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _grade2Controller,
                    decoration: const InputDecoration(
                      labelText: 'Nota 2',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _grade3Controller,
                    decoration: const InputDecoration(
                      labelText: 'Nota 3',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _calculateAverage,
              child: const Text('CALCULAR MÉDIA'),
            ),
            const SizedBox(height: 20),
            if (_result != null) _buildResult(),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _clearFields,
              child: const Text('APAGAR CAMPOS'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResult() {
    final result = _result!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Resultado:',
          style: TextStyle(fontSize: 18),
        ),
        const SizedBox(height: 8),
        Text.rich(
          TextSpan(
            text: 'Nome: ',
            children: [
              TextSpan(
                text: result.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        Text.rich(
          TextSpan(
            text: 'E-mail: ',
            children: [
              TextSpan(
                text: result.email,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        Text(
          'Notas: ${_formatNumber(result.grade1)} - ${_formatNumber(result.grade2)} - ${_formatNumber(result.grade3)}',
        ),
        Text(
          'Média: ${_formatNumber(result.average)}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
