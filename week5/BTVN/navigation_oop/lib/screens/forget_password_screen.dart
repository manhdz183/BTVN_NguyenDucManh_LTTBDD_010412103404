import 'package:flutter/material.dart';
import 'package:navigation_oop/models/reset_data.dart';
import 'verify_code_screen.dart';

class ForgetPasswordScreen extends StatefulWidget {
  final ResetData? data;

  const ForgetPasswordScreen({super.key, required this.data});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final emailCtrl = TextEditingController();
  var result = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 80),
            Image.asset("assets/images/logo.png", height: 60),
            const SizedBox(height: 16),
            const Text(
              "SmartTasks",
              style: TextStyle(fontSize: 18, color: Colors.blue),
            ),
            const SizedBox(height: 40),
            const Text(
              "Forget Password?",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Enter your Email, we will send you a verification code.",
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: emailCtrl,
              decoration: inputStyle("Your Email", Icons.email),
            ),
            const SizedBox(height: 24),
            primaryButton("Next", () async {
              bool isValidEmail(String email) {
                return RegExp(
                  r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                ).hasMatch(email);
              }

              if (!isValidEmail(emailCtrl.text)) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Vui lòng nhập email đúng định dạng (ví dụ: abc@gmail.com)',
                    ),
                    backgroundColor: Colors.redAccent,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
                return;
              }
              final data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => VerifyCodeScreen(email: emailCtrl.text),
                ),
              );

              if (data != null) {
                setState(() {
                  result = "Received data: $data";
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "Xác nhận thông tin:\n"
                      "• Email: ${data.email}\n"
                      "• Code: ${data.code}\n"
                      "• Password: ${data.password}",
                      style: const TextStyle(fontSize: 14),
                    ),
                    backgroundColor: Colors.blueGrey[800],
                    behavior:
                        SnackBarBehavior.floating, 
                    duration: const Duration(seconds: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    action: SnackBarAction(
                      label: 'OK',
                      textColor: Colors.amber,
                      onPressed: () {
                        // Thực hiện hành động tiếp theo nếu cần
                      },
                    ),
                  ),
                );
              }
            }),
            const SizedBox(height: 24),
            Text(result, style: const TextStyle(color: Colors.blue)),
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
