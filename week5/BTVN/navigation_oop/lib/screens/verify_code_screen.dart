import 'package:flutter/material.dart';
import 'reset_password_screen.dart';

class VerifyCodeScreen extends StatelessWidget {
  final String email;

  VerifyCodeScreen({super.key, required this.email});

  final c1 = TextEditingController();
  final c2 = TextEditingController();
  final c3 = TextEditingController();
  final c4 = TextEditingController();
  final c5 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: BackButton()),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 40),
            Image.asset("assets/images/logo.png", height: 60),
            const SizedBox(height: 16),
            const Text(
              "Verify Code",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              "Enter the code we sent to your registered Email",
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

           
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                codeBox(c1, context),
                codeBox(c2, context),
                codeBox(c3, context),
                codeBox(c4, context),
                codeBox(c5, context),
              ],
            ),

            const SizedBox(height: 32),
            primaryButton("Next", () {
              final code =
                  c1.text + c2.text + c3.text + c4.text + c5.text;

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => NewPasswordScreen(
                    email: email,
                    code: code,
                  ),
                ),
              );
            }),
            
          ],
        ),
      ),
    );
  }
}

Widget primaryButton(String text, VoidCallback onTap) {
  return SizedBox(
    width: double.infinity,
    height: 48,
    child: ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xff2F80ED),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(text),
    ),
  );
}
Widget codeBox(TextEditingController controller, BuildContext context) {
  return SizedBox(
    width: 50,
    height: 50,
    child: TextField(
      controller: controller,
      textAlign: TextAlign.center,
      keyboardType: TextInputType.number,
      maxLength: 1,
      decoration: InputDecoration(
        counterText: "",
        filled: true,
        fillColor: const Color.fromARGB(255, 149, 185, 255),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
      onChanged: (value) {
        if (value.isNotEmpty) {
          FocusScope.of(context).nextFocus();
        }
      },
    ),
  );
}
