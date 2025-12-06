import 'package:flutter/material.dart';

void main() {
  runApp(const FactorialApp());
}

class FactorialApp extends StatelessWidget {
  const FactorialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Factorial Calculator',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const FactorialHomePage(),
    );
  }
}

class FactorialHomePage extends StatefulWidget {
  const FactorialHomePage({super.key});

  @override
  State<FactorialHomePage> createState() => _FactorialHomePageState();
}

class _FactorialHomePageState extends State<FactorialHomePage> {
  final TextEditingController _controller = TextEditingController();
  String _result = "";

  int factorial(int n) {
    if (n < 0) throw Exception("Negative numbers not allowed.");
    return n <= 1 ? 1 : n * factorial(n - 1);
  }

  void _calculateFactorial() {
    try {
      final int number = int.parse(_controller.text);
      final int fact = factorial(number);
      setState(() {
        _result = "Factorial of $number is $fact";
      });
    } catch (e) {
      setState(() {
        _result = "Error: ${e.toString()}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Factorial Calculator")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter a non-negative integer",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _calculateFactorial,
              child: const Text("Calculate"),
            ),
            const SizedBox(height: 16),
            Text(
              _result,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
