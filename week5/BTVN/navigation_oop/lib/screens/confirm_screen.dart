import 'package:flutter/material.dart';
import '../models/reset_data.dart';

class ConfirmScreen extends StatefulWidget {
  final ResetData data;

  const ConfirmScreen({super.key, required this.data});

  @override
  State<ConfirmScreen> createState() => _ConfirmScreenState();
}

class _ConfirmScreenState extends State<ConfirmScreen> {
  bool _showPassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: BackButton()),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Image.asset("assets/images/logo.png", height: 60),
            const SizedBox(height: 16),
            const Text(
              "Confirm",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            TextField(
              readOnly: true,
              decoration: inputStyle(widget.data.email, Icons.person),
            ),
            const SizedBox(height: 16),
            TextField(
              readOnly: true,
              decoration: inputStyle(widget.data.code, Icons.lock),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: TextEditingController(text: widget.data.password),
              readOnly: true,
              obscureText: _showPassword,
              decoration: inputStyle("Password", Icons.lock_outline).copyWith(
                suffixIcon: IconButton(
                  icon: Icon(
                    _showPassword ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      _showPassword = !_showPassword;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 24),
            primaryButton("Submit", () {
            Navigator.pop(context, widget.data);
            }),
          ],
        ),
      ),
    );
  }
}

InputDecoration inputStyle(String hint, IconData icon) {
  return InputDecoration(
    hintText: hint,
    prefixIcon: Icon(icon),
    filled: true,
    fillColor: const Color(0xffF7F8FA),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
  );
}

Widget primaryButton(String text, VoidCallback onTap) {
  return SizedBox(
    width: double.infinity,
    height: 48,
    child: ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xff2F80ED),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(text),
    ),
  );
}
