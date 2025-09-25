import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contador Inteligente',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const MyHomePage(title: 'Contador Inteligente'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  bool _showSpecialMessage = false;

  // Função para incrementar o contador
  void _incrementCounter(int value) {
    setState(() {
      _counter += value;
      _checkMilestone();
    });
  }

  // Função para decrementar o contador
  void _decrementCounter(int value) {
    setState(() {
      if (_counter - value >= 0) {
        _counter -= value;
      } else {
        _counter = 0;
      }
      _checkMilestone();
    });
  }

  // Função para resetar o contador
  void _resetCounter() {
    setState(() {
      _counter = 0;
      _showSpecialMessage = false;
    });
  }

  // Função para verificar marcos importantes
  void _checkMilestone() {
    if (_counter == 10 || _counter == 50 || _counter == 100) {
      HapticFeedback.vibrate(); // Vibração ao atingir marcos
    }
    
    _showSpecialMessage = _counter >= 100;
  }

  // Função para obter a cor do contador baseado no valor
  Color _getCounterColor() {
    return _counter > 0 ? Colors.green : Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Valor atual do contador:',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            Text(
              '$_counter',
              style: TextStyle(
                fontSize: 60,
                fontWeight: FontWeight.bold,
                color: _getCounterColor(),
              ),
            ),
            if (_showSpecialMessage)
              Container(
                margin: const EdgeInsets.only(top: 20),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Parabéns! Você chegou a 100!',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildButton(-5, '-5', Colors.orange),
                const SizedBox(width: 10),
                _buildButton(-1, '-1', Colors.red),
                const SizedBox(width: 10),
                _buildButton(1, '+1', Colors.green),
                const SizedBox(width: 10),
                _buildButton(5, '+5', Colors.blue),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _resetCounter,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              child: const Text('Resetar', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(int value, String label, Color color) {
    return ElevatedButton(
      onPressed: () {
        if (value > 0) {
          _incrementCounter(value);
        } else {
          _decrementCounter(value.abs());
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(vertical: 10),
      ),
      child: Text(label),
    );
  }
}
