import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Thực hành 03',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Thực hành 03'),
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
  final TextEditingController _aController = TextEditingController();
  final TextEditingController _bController = TextEditingController();

  String _resultText = '';
  String _selectedOp = '';

  @override
  void dispose() {
    _aController.dispose();
    _bController.dispose();
    super.dispose();
  }

  void _compute(String op) {
    final String aText = _aController.text.trim();
    final String bText = _bController.text.trim();

    final double? a = double.tryParse(aText.replaceAll(',', '.'));
    final double? b = double.tryParse(bText.replaceAll(',', '.'));

    setState(() {
      _selectedOp = op;

      if (a == null || b == null) {
        _resultText = 'Vui lòng nhập hai số hợp lệ.';
        return;
      }

      double res;
      switch (op) {
        case '+':
          res = a + b;
          break;
        case '-':
          res = a - b;
          break;
        case '*':
          res = a * b;
          break;
        case '/':
          if (b == 0) {
            _resultText = 'Không thể chia cho 0';
            return;
          }
          res = a / b;
          break;
        default:
          _resultText = '';
          return;
      }

      // Display integer when possible
      if (res == res.toInt()) {
        _resultText = '${res.toInt()}';
      } else {
        _resultText = res.toString();
      }
    });
  }

  Widget _opButton(String op, Color color) {
    final bool isSelected = _selectedOp == op;
    return SizedBox(
      width: 56,
      height: 48,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected ? color.withOpacity(0.9) : color,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: () => _compute(op),
        child: Text(
          op,
          style: const TextStyle(fontSize: 20, color: Colors.white),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            TextField(
              controller: _aController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Nhập số thứ nhất',
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _opButton('+', Colors.red),
                _opButton('-', Colors.orange),
                _opButton('*', Colors.purple),
                _opButton('/', Colors.black),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _bController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Nhập số thứ hai',
              ),
            ),
            const SizedBox(height: 20),
            const Text('Kết quả:', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _resultText.isEmpty ? '-' : _resultText,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () {
                setState(() {
                  _aController.clear();
                  _bController.clear();
                  _resultText = '';
                  _selectedOp = '';
                });
              },
              child: const Text('Xóa', style: TextStyle(color: Colors.black54)),
            ),
          ],
        ),
      ),
    );
  }
}
